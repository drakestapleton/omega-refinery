#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-Command Runner for the 8-Track Pure Seeded OM-2 Millennium & Frontier Experiment Suite
# Usage:
#   sh scripts/run_millennium_suite.sh local [rounds]   # Native Apple Silicon Mach-O (MacBook)
#   sh scripts/run_millennium_suite.sh spark [rounds]   # Static zero-libc AArch64 ELF + Lean 4 seal on Spark (cores 2-19, zero VFIO touch)
#   sh scripts/run_millennium_suite.sh both  [rounds]   # Run local + spark + cross-platform parity check
set -eu

MODE="${1:-local}"
ROUNDS="${2:-50000}"
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
REMOTE_DIR="/home/drakestapleton/workspace/yang-gb10"
OMEGA_DIR="/home/drakestapleton/canon/omega-mv"
OMC_PIN="28fca13d44054e26f78c33d1753fd5c005d08e9144d95985c90bd75b60885072"

run_local() {
  echo "=== [LOCAL] Static .om Hazard Check (src/refinery_millennium.om) ==="
  if [ -x "$HOME/.local/bin/omega-inspector-hook" ]; then
    OMEGA_INSPECTOR_STRICT=1 "$HOME/.local/bin/omega-inspector-hook" "$ROOT/src/refinery_millennium.om"
  fi
  echo "=== [LOCAL] Compiling Native Apple Silicon ARM64 Mach-O (Zero C/GCC) ==="
  mkdir -p "$ROOT/build"
  {
    printf 'target a64macos\nom2\n'
    cat "$ROOT/src/refinery_u512.om" "$ROOT/src/refinery_tracks.om" "$ROOT/src/refinery_millennium.om" "$ROOT/src/refinery_main.om"
  } | "$HOME/.local/bin/omc" > "$ROOT/build/omega-refinery-macos.tmp"
  chmod 755 "$ROOT/build/omega-refinery-macos.tmp"
  codesign --force --sign - "$ROOT/build/omega-refinery-macos.tmp" >/dev/null 2>&1
  mv -f "$ROOT/build/omega-refinery-macos.tmp" "$ROOT/build/omega-refinery-macos"
  echo "=== [LOCAL] Running 9-Track Positive + Negative Control Gate & Millennium Sweep ($ROUNDS boxes) ==="
  "$ROOT/build/omega-refinery-macos" selftest > "$ROOT/build/local_selftest.tsv"
  cat "$ROOT/build/local_selftest.tsv"
  "$ROOT/build/omega-refinery-macos" millennium "$ROUNDS" > "$ROOT/build/local_millennium.tsv"
  tail -n 3 "$ROOT/build/local_millennium.tsv"
}

run_spark() {
  echo "=== [SPARK] Syncing 8-track sources & 21-theorem Lean 4 sealer to spark:$REMOTE_DIR ==="
  ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 spark \
    "mkdir -p '$REMOTE_DIR/src' '$REMOTE_DIR/proofs' '$REMOTE_DIR/build' '$REMOTE_DIR/evidence/refinery' '$REMOTE_DIR/scripts'"
  COPYFILE_DISABLE=1 tar --exclude='.git' --exclude='._*' --exclude='.DS_Store' -C "$ROOT" -cf - \
    src/refinery_u512.om src/refinery_tracks.om src/refinery_millennium.om src/refinery_main.om \
    proofs/RefinerySeal.lean \
    scripts/refinery_24x7.sh scripts/run_millennium_suite.sh \
    | ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 spark "tar -C '$REMOTE_DIR' -xf -"

  echo "=== [SPARK] Compiling Static Zero-Libc AArch64 ELF (Pinned omc $OMC_PIN) ==="
  ssh -o ConnectTimeout=8 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 spark "set -eu
    got=\$(sha256sum '$OMEGA_DIR/seed/out/omc' | cut -d' ' -f1)
    if [ \"\$got\" != '$OMC_PIN' ]; then
      echo \"FAIL: omc sha256=\$got expected=$OMC_PIN\" >&2
      exit 2
    fi
    {
      printf 'om2\n'
      cat '$REMOTE_DIR/src/refinery_u512.om' '$REMOTE_DIR/src/refinery_tracks.om' '$REMOTE_DIR/src/refinery_millennium.om' '$REMOTE_DIR/src/refinery_main.om'
    } | '$OMEGA_DIR/seed/out/omc' > '$REMOTE_DIR/build/omega-refinery.tmp'
    chmod 755 '$REMOTE_DIR/build/omega-refinery.tmp'
    mv -f '$REMOTE_DIR/build/omega-refinery.tmp' '$REMOTE_DIR/build/omega-refinery'
    sha256sum '$REMOTE_DIR/build/omega-refinery'
    file '$REMOTE_DIR/build/omega-refinery'
    readelf -d '$REMOTE_DIR/build/omega-refinery' | head -n 3
    echo '=== [SPARK] Running 9/9 Selftest & Millennium Sweep ($ROUNDS boxes) on Grace cores 2-19 ==='
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' selftest > '$REMOTE_DIR/evidence/refinery/selftest.tsv'
    cat '$REMOTE_DIR/evidence/refinery/selftest.tsv'
    taskset -c 2-19 nice -n 10 '$REMOTE_DIR/build/omega-refinery' millennium '$ROUNDS' > '$REMOTE_DIR/evidence/refinery/millennium.tsv'
    tail -n 3 '$REMOTE_DIR/evidence/refinery/millennium.tsv'
    echo '=== [SPARK] Verifying 21-Theorem Lean 4 Kernel Seal (0 sorry, 0 native_decide) ==='
    export PATH=\"\$HOME/.elan/bin:\$PATH\"
    taskset -c 2-19 nice -n 10 lean '$REMOTE_DIR/proofs/RefinerySeal.lean' > '$REMOTE_DIR/evidence/refinery/lean_seal.log' 2>&1
    cat '$REMOTE_DIR/evidence/refinery/lean_seal.log'
    if grep -E 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler' '$REMOTE_DIR/evidence/refinery/lean_seal.log' >/dev/null 2>&1; then
      echo 'FAIL: forbidden axiom detected in Lean 4 seal!' >&2
      exit 3
    fi
    echo 'LEAN4_SEAL_21_THEOREMS_PASS'
  "
}

case "$MODE" in
  local) run_local ;;
  spark) run_spark ;;
  both)
    run_local
    run_spark
    echo "=== [PARITY] Comparing MacBook ARM64 Mach-O vs Spark AArch64 Static ELF Selftest TSV ==="
    ssh -o ConnectTimeout=8 spark "cat '$REMOTE_DIR/evidence/refinery/selftest.tsv'" > "$ROOT/build/spark_selftest.tsv"
    cmp -s "$ROOT/build/local_selftest.tsv" "$ROOT/build/spark_selftest.tsv"
    echo "CROSS_PLATFORM_SELFTEST_PARITY_BIT_EXACT_PASS"
    ;;
  *)
    echo "Usage: $0 [local|spark|both] [rounds]" >&2
    exit 2
    ;;
esac
