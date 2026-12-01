# `omega-refinery` — Live Hardware & Lean 4 Audit Receipt (`v0.2.0` 8-Track Suite)

- **Date:** `2026-11-30`
- **Canonical Repository:** https://interplane.io/ (`spark:git/omega-refinery.git`, GitHub mirror: https://github.com/drakestapleton/omega-refinery)
- **Compiler:** Pure seeded `OM-2` (`omc` pinned SHA-256 `28fca13d44054e26f78c33d1753fd5c005d08e9144d95985c90bd75b60885072`; **zero C, zero `gcc`, zero `libc`, zero CUDA, zero `nvidia.ko`, zero custom `.ko`**)
- **Refinery Static ELF (`v0.2.0`):** `omega-refinery` (`45,756`-byte static zero-libc AArch64 ELF, `readelf -d`: no dynamic section, SHA-256 `ede29089737eef86f71aadfaae65889da20c2eb5e43e37a5eba6f857e584516c`)
- **Cross-Platform Parity:** `CROSS_PLATFORM_SELFTEST_PARITY_BIT_EXACT_PASS` (bit-exact `selftest.tsv` across Apple Silicon ARM64 Mach-O and DGX Spark Linux AArch64 static ELF; `omega-inspector --strict` `src/refinery_millennium.om`: `scanned=1 clean=1 advisory=0 blocked=0`)
- **Historical Driverless VFIO Anchor (`2026-11-29`):** `omega-vfio-compute 64 --hold` (`132,912`-byte static AArch64 ELF, SHA-256 `d04aac597a0e344933c39e2da979fb1d4bcd30033970b739c6da9697af29cc9e`)

---

## 1. Live Silicon & Driverless VFIO M2 Telemetry (`spark-b87b`, `2026-11-29` Anchor)

- **Host / Kernel:** `spark-b87b` (`Linux 7.0.0-1019-nvidia`, one-shot GRUB `DGX OS GNU/Linux (Omega VFIO IORT Initrd M2)`)
- **Zero-Driver Verification:** `lsmod | grep ^nvidia` returned `0` modules; `efivarfs` mounted `ro` (zero UEFI NVRAM / SPI flash touch); `BIND_VFIO_SAFE: PASS` (`bdf=000f:01:00.0`, `drv=vfio-pci`, `disable_idle_d3=Y`, `reset_method=<empty>`, `group=/dev/vfio/20`)
- **GPU Verdicts (2026-11-28 Audit Standard):**
  - `verdict: FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `gemm_shape=16x8x128`, `ctas=48`, `warps=384`, `payload_bytes=68719476736`, `tflops=990.24`, `hi_va=0x0000001ffffff000`)
  - `microkernel_probe_verdict: MICROKERNEL_SASS_PASS` (`M16` `marker=0x16c0ffee`, `neg_ctrl=0`, `fault_st=0`)
  - `XID_DELTA=0` (`XID0=0`, `XID1=0`, fail-closed `sudo -n dmesg`, `DMESG_BASE=1498`, `DMESG_AFTER=1498`)
  - `DMESG_FAULTS=0` (`0` SMMU/IOMMU faults, `0` FLR, `0` Secondary Bus Resets)
- **2026-11-30 Grace CPU Run Scope (`HOST-VERIFIED`):** Tracks 5–8 and the `50,010`-certificate Millennium sweep ran exclusively on Spark Grace ARMv9 cores `2–19` (`taskset -c 2-19 nice -n 10`) and Apple Silicon ARM64 CPU without disturbing active VFIO workload PID `69505` (`/dev/vfio/20`); GB10 SM121 GPU offload for Tracks 5–8 remains explicitly `NOT_RUN`.

---

## 2. Eight-Track 512-Bit Exact Algebraic & Millennium Gate (`9/9` Positive PASS, `9/9` Negative REJECTED)

- `TRACK1_MATMUL_4X4`: Strassen-squared rank-49 passes `4,096/4,096` Brent equations (`0` errs); corrupt-`W` neg ctrl rejected (`16` errs); `hunt 20000` passed with `0` Brent invariant errors (`docs/evidence/hunt.tsv`).
- `TRACK2_PQ_MLKEM_3329`: `3,329/3,329` 3-nibble exact reconstruction; `256 × 15 × 15 = 57,600 < 2^24` FP32 headroom; unsigned Barrett `m = 20158` PASS; signed Kyber `m = 20159` neg ctrl rejected at `x = 11,078,911`.
- `TRACK2_PQ_MLDSA_8380417`: Shift-13 reduction exact (`0` errs); wrong shift-12 neg ctrl rejected (`64/64` errs).
- `TRACK3_OPT_4BYTE_CARRY`: Exact 512-bit gradient conservation `∑ g = Q·W + R` (`4,096` steps); naive quantized SGD neg ctrl rejected.
- `TRACK4_YM_INV4_POLEFREE`: Flow-smeared denominator `D >= 50000` PASS; bare `ADJ_PLAQ_S0` pole at `beta=2.30` rejected.
- `TRACK5_NS_AUDUSSE_WB` (`EXP-NS-01`): Exact integer Audusse–Bouchut hydrostatic reconstruction gives `0` net force across emergent dry obstacle (`b=950 > eta=700`), `0` mass drift, and `>4×` UV checkerboard damping; naive raw `eta_R - eta_L` + unstable centered stencil neg ctrl rejected (`2` errs).
- `TRACK6_YM_CROSSOVER_IV` (`EXP-YM-02`): `64`-box contiguous outward-rounded interval RG cover on `beta in [2.20, 2.60]` (`R_hi < 0.92 < 1.0`, `denom_lo >= 0.05`) PASS; gapped cover + UV pole neg ctrl rejected (`3` errs). Refined to `50,000` contiguous boxes in `5.64 ms` on Spark (`docs/evidence/millennium.tsv`).
- `TRACK7_PNP_RUP_UNSAT` (`EXP-PNP-03`): Pure-OM-2 Reverse Unit Propagation (`RUP`) UNSAT checker verifies `10`-step refutation of `PHP(4,3)` (`22` base clauses, `12` vars) to `{}` (`0` errs); forged non-implied shortcut clause rejected (`1` err).
- `TRACK8_GEO_DELSARTE_LP` (`EXP-GEO-04`): Exact Wolfram-verified degree-4 Delsarte polynomial `P(t) = 2(t+1)(2t+1)^2(2t-1) = 6 T_0 + 12 T_1 + 10 T_2 + 6 T_3 + 2 T_4` passes non-positivity on `[-1, 1/2]` and sharp `d=2` kissing bound `P(1)/c_0 = 6` (`0` errs); fake `N <= 5` bound (`c_0 = 8`) rejected (`224` errs).

---

## 3. Lean 4 Permanent Sealer (`proofs/RefinerySeal.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- **Exact `#print axioms` output (`21/21` theorems — `17` positive + `4` formal Lean broken-model refutations):**
  - `'RefinerySeal.strassen_2x2_exact' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.flip_move_exact' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.moosbauer_poole_plus_exact' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.strassen_4x4_rank49_lt_naive' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.mlkem_3329_three_nibble_reconstruct' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.mlkem_fp32_exact_headroom' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.mlkem_3329_pow12_mod' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.mlkem_3329_unsigned_barrett_exact' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'RefinerySeal.mldsa_8380417_shift_add_congruent' depends on axioms: [propext]`
  - `'RefinerySeal.carry_opt_step_conserves' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ym_inv4_pole_free' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'RefinerySeal.audusse_lake_at_rest_exact' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.naive_dry_pillar_kick_refuted' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.conservative_flux_telescopes_4' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ym_contiguous_cover_contractive' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ym_gapped_cover_refuted' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.rup_step_preserves_unsat' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.forged_rup_step_refuted' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.delsarte_kissing_duality_bound' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.delsarte_d2_poly_nonpos' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.delsarte_fake_bound_refuted' depends on axioms: [propext, Quot.sound]`
- **Broken-model negative controls (`broken_model_controls`):** `9/9` runtime controls rejected in `docs/evidence/selftest.tsv` plus `4/4` formal Lean 4 broken-model negative controls refuted (`naive_dry_pillar_kick_refuted`, `ym_gapped_cover_refuted`, `forged_rup_step_refuted`, `delsarte_fake_bound_refuted`).

---

## 4. Verification

```sh
sh scripts/run_millennium_suite.sh both 50000
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
```
