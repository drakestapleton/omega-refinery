#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-Command Runner for the 14-Track Pure Seeded OM-2 Millennium & Frontier Math Collider (v0.4.0, zero Wolfram)
# Usage:
#   sh scripts/run_millennium_suite.sh local [rounds]   # Native Apple Silicon Mach-O (MacBook) + OMSC01 capsule
#   sh scripts/run_millennium_suite.sh spark [rounds]   # Static zero-libc AArch64 ELF + OMSC01 + 37-thm Lean 4 on Spark (cores 2-19, zero VFIO touch)
#   sh scripts/run_millennium_suite.sh both  [rounds]   # Run local + spark + bit-exact TSV & OMSC01 capsule parity + GB10 preflight
set -eu

MODE="${1:-local}"
ROUNDS="${2:-50000}"
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
REMOTE_DIR="/home/drakestapleton/workspace/yang-gb10"
OMEGA_DIR="/home/drakestapleton/canon/omega-mv"
OMC_PIN="28fca13d44054e26f78c33d1753fd5c005d08e9144d95985c90bd75b60885072"
SPARK_HOST=""

resolve_spark_host() {
  if [ -n "$SPARK_HOST" ]; then
    return 0
  fi
  if ssh -o ConnectTimeout=5 -o BatchMode=yes spark true >/dev/null 2>&1; then
    SPARK_HOST="spark"
  elif ssh -o ConnectTimeout=5 -o BatchMode=yes drakestapleton@192.168.1.108 true >/dev/null 2>&1; then
    SPARK_HOST="drakestapleton@192.168.1.108"
  else
    echo "FAIL: unable to reach Spark via 'spark' or 'drakestapleton@192.168.1.108'" >&2
    exit 1
  fi
}

run_local() {
  echo "=== [LOCAL] Static .om Hazard Check (refinery_millennium.om, refinery_wave2.om, refinery_wave3.om) ==="
  if [ -x "$HOME/.local/bin/omega-inspector-hook" ]; then
    OMEGA_INSPECTOR_STRICT=1 "$HOME/.local/bin/omega-inspector-hook" \
      "$ROOT/src/refinery_millennium.om" "$ROOT/src/refinery_wave2.om" "$ROOT/src/refinery_wave3.om"
  fi
  echo "=== [LOCAL] Compiling Native Apple Silicon ARM64 Mach-O (Zero C/GCC/Wolfram) ==="
  mkdir -p "$ROOT/build"
  {
    printf 'target a64macos\nom2\n'
    cat "$ROOT/src/refinery_u512.om" "$ROOT/src/refinery_tracks.om" "$ROOT/src/refinery_millennium.om" \
        "$ROOT/src/refinery_wave2.om" "$ROOT/src/refinery_wave3.om" "$ROOT/src/refinery_main.om"
  } | "$HOME/.local/bin/omc" > "$ROOT/build/omega-refinery-macos.tmp"
  chmod 755 "$ROOT/build/omega-refinery-macos.tmp"
  codesign --force --sign - "$ROOT/build/omega-refinery-macos.tmp" >/dev/null 2>&1
  mv -f "$ROOT/build/omega-refinery-macos.tmp" "$ROOT/build/omega-refinery-macos"
  echo "=== [LOCAL] Running 15-Gate Positive + Negative Control Suite, Millennium, Wave 2 & Wave 3 Collider ($ROUNDS boxes) ==="
  "$ROOT/build/omega-refinery-macos" selftest > "$ROOT/build/local_selftest.tsv"
  cat "$ROOT/build/local_selftest.tsv"
  "$ROOT/build/omega-refinery-macos" millennium "$ROUNDS" > "$ROOT/build/local_millennium.tsv"
  tail -n 3 "$ROOT/build/local_millennium.tsv"
  "$ROOT/build/omega-refinery-macos" wave2 "$ROUNDS" > "$ROOT/build/local_wave2.tsv"
  tail -n 4 "$ROOT/build/local_wave2.tsv"
  "$ROOT/build/omega-refinery-macos" wave3 "$ROUNDS" > "$ROOT/build/local_wave3.tsv"
  tail -n 4 "$ROOT/build/local_wave3.tsv"
  "$ROOT/build/omega-refinery-macos" caps > "$ROOT/build/local_millennium_wave3.omp"
  if [ -x "$HOME/.local/bin/omega-inspector" ]; then
    "$HOME/.local/bin/omega-inspector" verify-capsule "$ROOT/build/local_millennium_wave3.omp"
  fi
}

run_spark() {
  resolve_spark_host
  echo "=== [SPARK] Syncing 14-track sources & 37-theorem Lean 4 sealer to ${SPARK_HOST}:${REMOTE_DIR} ==="
  ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 "$SPARK_HOST" \
    "mkdir -p '$REMOTE_DIR/src' '$REMOTE_DIR/proofs' '$REMOTE_DIR/build' '$REMOTE_DIR/evidence/refinery' '$REMOTE_DIR/scripts'"
  COPYFILE_DISABLE=1 tar --exclude='.git' --exclude='._*' --exclude='.DS_Store' -C "$ROOT" -cf - \
    src/refinery_u512.om src/refinery_tracks.om src/refinery_millennium.om src/refinery_wave2.om src/refinery_wave3.om src/refinery_main.om \
    proofs/RefinerySeal.lean \
    scripts/refinery_24x7.sh scripts/run_millennium_suite.sh scripts/run_wave2_gb10_preflight.sh \
    | ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 "$SPARK_HOST" "tar -C '$REMOTE_DIR' -xf -"

  echo "=== [SPARK] Compiling Static Zero-Libc AArch64 ELF (Pinned omc $OMC_PIN) ==="
  ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 "$SPARK_HOST" "set -eu
    got=\$(sha256sum '$OMEGA_DIR/seed/out/omc' | cut -d' ' -f1)
    if [ \"\$got\" != '$OMC_PIN' ]; then
      echo \"FAIL: omc sha256=\$got expected=$OMC_PIN\" >&2
      exit 2
    fi
    {
      printf 'om2\n'
      cat '$REMOTE_DIR/src/refinery_u512.om' '$REMOTE_DIR/src/refinery_tracks.om' '$REMOTE_DIR/src/refinery_millennium.om' '$REMOTE_DIR/src/refinery_wave2.om' '$REMOTE_DIR/src/refinery_wave3.om' '$REMOTE_DIR/src/refinery_main.om'
    } | '$OMEGA_DIR/seed/out/omc' > '$REMOTE_DIR/build/omega-refinery.tmp'
    chmod 755 '$REMOTE_DIR/build/omega-refinery.tmp'
    mv -f '$REMOTE_DIR/build/omega-refinery.tmp' '$REMOTE_DIR/build/omega-refinery'
    sha256sum '$REMOTE_DIR/build/omega-refinery'
    file '$REMOTE_DIR/build/omega-refinery'
    readelf -d '$REMOTE_DIR/build/omega-refinery' | head -n 3
    echo '=== [SPARK] Running 15/15 Selftest, Millennium, Wave 2 & Wave 3 Collider ($ROUNDS boxes) on Grace cores 2-19 ==='
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' selftest > '$REMOTE_DIR/evidence/refinery/selftest.tsv'
    cat '$REMOTE_DIR/evidence/refinery/selftest.tsv'
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' millennium '$ROUNDS' > '$REMOTE_DIR/evidence/refinery/millennium.tsv'
    tail -n 3 '$REMOTE_DIR/evidence/refinery/millennium.tsv'
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' wave2 '$ROUNDS' > '$REMOTE_DIR/evidence/refinery/wave2.tsv'
    tail -n 4 '$REMOTE_DIR/evidence/refinery/wave2.tsv'
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' wave3 '$ROUNDS' > '$REMOTE_DIR/evidence/refinery/wave3.tsv'
    tail -n 4 '$REMOTE_DIR/evidence/refinery/wave3.tsv'
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' caps > '$REMOTE_DIR/evidence/refinery/millennium_wave3.omp'
    sha256sum '$REMOTE_DIR/evidence/refinery/millennium_wave3.omp'
    if [ -x \"\$HOME/.local/bin/omega-inspector\" ]; then
      \"\$HOME/.local/bin/omega-inspector\" verify-capsule '$REMOTE_DIR/evidence/refinery/millennium_wave3.omp'
    fi
    echo '=== [SPARK] Verifying 37-Theorem Lean 4 Kernel Seal (0 sorry, 0 native_decide) ==='
    export PATH=\"\$HOME/.elan/bin:\$PATH\"
    taskset -c 2-19 nice -n 10 lean '$REMOTE_DIR/proofs/RefinerySeal.lean' > '$REMOTE_DIR/evidence/refinery/lean_seal.log' 2>&1
    cat '$REMOTE_DIR/evidence/refinery/lean_seal.log'
    if grep -E 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler' '$REMOTE_DIR/evidence/refinery/lean_seal.log' >/dev/null 2>&1; then
      echo 'FAIL: forbidden axiom detected in Lean 4 seal!' >&2
      exit 3
    fi
    ax_cnt=\$(grep -c \"^'RefinerySeal\.\" '$REMOTE_DIR/evidence/refinery/lean_seal.log')
    if [ \"\$ax_cnt\" -ne 37 ]; then
      echo \"FAIL: expected 37 Lean 4 axiom lines, got \$ax_cnt\" >&2
      exit 4
    fi
    echo 'LEAN4_SEAL_37_THEOREMS_PASS'
  "
}

case "$MODE" in
  local) run_local ;;
  spark) run_spark ;;
  both)
    run_local
    run_spark
    resolve_spark_host
    echo "=== [PARITY] Comparing MacBook ARM64 Mach-O vs Spark AArch64 Static ELF (Selftest TSV & 672-Byte OMSC01 Capsule) ==="
    ssh -o ConnectTimeout=8 "$SPARK_HOST" "cat '$REMOTE_DIR/evidence/refinery/selftest.tsv'" > "$ROOT/build/spark_selftest.tsv"
    ssh -o ConnectTimeout=8 "$SPARK_HOST" "cat '$REMOTE_DIR/evidence/refinery/millennium_wave3.omp'" > "$ROOT/build/spark_millennium_wave3.omp"
    cmp -s "$ROOT/build/local_selftest.tsv" "$ROOT/build/spark_selftest.tsv"
    echo "CROSS_PLATFORM_SELFTEST_PARITY_BIT_EXACT_PASS"
    cmp -s "$ROOT/build/local_millennium_wave3.omp" "$ROOT/build/spark_millennium_wave3.omp"
    echo "CROSS_PLATFORM_CAPSULE_PARITY_BIT_EXACT_PASS"
    echo "=== [PREFLIGHT] Read-Only Spark GB10 VFIO Status Check (Zero GPU Touch) ==="
    sh "$ROOT/scripts/run_wave2_gb10_preflight.sh"
    ;;
  *)
    echo "Usage: $0 [local|spark|both] [rounds]" >&2
    exit 2
    ;;
esac
