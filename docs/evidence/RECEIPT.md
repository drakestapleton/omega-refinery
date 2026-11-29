# `omega-refinery` — Live Hardware & Lean 4 Audit Receipt

- **Date:** `2026-11-29`
- **Canonical Repository:** `https://interplane.io/drakestapleton/omega-refinery` (GitHub mirror: `https://github.com/drakestapleton/omega-refinery`)
- **Compiler:** Pure seeded `OM-2` (`omc` pinned SHA-256 `28fca13d44054e26f78c33d1753fd5c005d08e9144d95985c90bd75b60885072`; **zero C, zero `gcc`, zero `libc`, zero CUDA, zero `nvidia.ko`, zero custom `.ko`**)
- **Refinery Static ELF:** `omega-refinery` (`29,488`-byte static AArch64 ELF, SHA-256 `9f71583448bb4e26bfd6f05af12fc652a4a332704a84db17e514d9bb6023a034`)
- **Persistent Driverless VFIO Anchor:** `omega-vfio-compute 64 --hold` (`132,912`-byte static AArch64 ELF, SHA-256 `d04aac597a0e344933c39e2da979fb1d4bcd30033970b739c6da9697af29cc9e`, live PID `283462`)

---

## 1. Live Silicon & Driverless VFIO M2 Telemetry (`spark-b87b`)

- **Host / Kernel:** `spark-b87b` (`Linux 7.0.0-1019-nvidia`, one-shot GRUB `DGX OS GNU/Linux (Omega VFIO IORT Initrd M2)`)
- **Zero-Driver Verification:** `lsmod | grep ^nvidia` returned `0` modules; `efivarfs` mounted `ro` (zero UEFI NVRAM / SPI flash touch); `BIND_VFIO_SAFE: PASS` (`bdf=000f:01:00.0`, `drv=vfio-pci`, `disable_idle_d3=Y`, `reset_method=<empty>`, `group=/dev/vfio/20`)
- **GPU Verdicts (2026-11-28 Audit Standard):**
  - `verdict: FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `gemm_shape=16x8x128`, `ctas=48`, `warps=384`, `payload_bytes=68719476736`, `tflops=990.24`, `hi_va=0x0000001ffffff000`)
  - `microkernel_probe_verdict: MICROKERNEL_SASS_PASS` (`M16` `marker=0x16c0ffee`, `neg_ctrl=0`, `fault_st=0`)
  - `XID_DELTA=0` (`XID0=0`, `XID1=0`, fail-closed `sudo -n dmesg`, `DMESG_BASE=1498`, `DMESG_AFTER=1498`)
  - `DMESG_FAULTS=0` (`0` SMMU/IOMMU faults, `0` FLR, `0` Secondary Bus Resets)

---

## 2. Four-Track 512-Bit Exact Algebraic Gate (`5/5` Positive PASS, `5/5` Negative REJECTED)

- `TRACK1_MATMUL_4X4`: Strassen-squared rank-49 passes `4,096/4,096` Brent equations (`0` errs); corrupt-`W` neg ctrl rejected (`16` errs); `222/222` consecutive `100,000`-step Moosbauer–Poole waves (`22.2M` steps) passed with `0` Brent invariant errors.
- `TRACK2_PQ_MLKEM_3329`: `3,329/3,329` 3-nibble exact reconstruction; `256 × 15 × 15 = 57,600 < 2^24` FP32 headroom; unsigned Barrett `m = 20158` PASS; signed Kyber `m = 20159` neg ctrl rejected at `x = 11,078,911`.
- `TRACK2_PQ_MLDSA_8380417`: Shift-13 reduction exact (`0` errs); wrong shift-12 neg ctrl rejected (`64/64` errs).
- `TRACK3_OPT_4BYTE_CARRY`: Exact 512-bit gradient conservation `∑ g = Q·W + R` (`4,096` steps); naive quantized SGD neg ctrl rejected.
- `TRACK4_YM_INV4_POLEFREE`: Flow-smeared denominator `D >= 50000` PASS; bare `ADJ_PLAQ_S0` pole at `beta=2.30` rejected.

---

## 3. Lean 4 Permanent Sealer (`proofs/RefinerySeal.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- **Exact `#print axioms` output (`11/11` theorems):**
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
- **Broken-model negative controls (`broken_model_controls`):** `5/5` executed and rejected in `docs/evidence/selftest.tsv`.

---

## 4. Verification

```sh
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
```
