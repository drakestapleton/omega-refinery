# `omega-refinery` — Live Hardware, OMSC01 Capsule & Lean 4 Audit Receipt (`v0.4.0` 14-Track Math Collider)

- **Date:** `2026-11-30`
- **Canonical Repository:** https://interplane.io/ (`spark:git/omega-refinery.git`, GitHub mirror: https://github.com/drakestapleton/omega-refinery)
- **Compiler:** Pure seeded `OM-2` (`omc` pinned SHA-256 `28fca13d44054e26f78c33d1753fd5c005d08e9144d95985c90bd75b60885072`; **zero Wolfram for Waves 2–3, zero C, zero `gcc`, zero `libc`, zero CUDA, zero `nvidia.ko`, zero custom `.ko`**)
- **Refinery Static ELF (`v0.4.0`):** `omega-refinery` (`105,280`-byte static zero-libc AArch64 ELF, `readelf -d`: no dynamic section, SHA-256 `519a72e4af0bbe07e442a220a894b8f0c0f285e0225a0c4b4fedfa2ed4231b2f`)
- **`OMSC01` Epistemic Capsule (`v0.4.0`):** `docs/evidence/millennium_wave3.omp` (`672`-byte Goldilocks $\mathbb{F}_p$ 10-stage binary capsule, SHA-256 `c622a37516aaef399d32edd67e19ded0c5f4434563cd9c50503a84e2c1764833`, `omh08_x0=0x5e6bd99d48ecdccc`, `root_digest=0xf04cebb02bdb37ff`, verified `PASS` by `omega-inspector verify-capsule` on both MacBook and Spark; `15` claims / `15` neg_ctrls / `37` Lean 4 theorems; all 6 red-team capsule controls `rc=61..66` enforced)
- **Cross-Platform Parity:** `CROSS_PLATFORM_SELFTEST_PARITY_BIT_EXACT_PASS` and `CROSS_PLATFORM_CAPSULE_PARITY_BIT_EXACT_PASS` (bit-exact `selftest.tsv` and `672`-byte `millennium_wave3.omp` across Apple Silicon ARM64 Mach-O and DGX Spark Linux AArch64 static ELF; `omega-inspector --strict` on `src/refinery_millennium.om`, `src/refinery_wave2.om`, `src/refinery_wave3.om`: `scanned=3 clean=3 advisory=0 blocked=0`)
- **Historical Driverless VFIO Anchor (`2026-11-29`):** `omega-vfio-compute 64 --hold` (`132,912`-byte static AArch64 ELF, SHA-256 `d04aac597a0e344933c39e2da979fb1d4bcd30033970b739c6da9697af29cc9e`)

---

## 1. Live Silicon, Driverless VFIO M2 Telemetry & Hardware Preflight (`spark-b87b`)

- **Host / Kernel:** `spark-b87b` (`Linux 7.0.0-1019-nvidia`, one-shot GRUB `DGX OS GNU/Linux (Omega VFIO IORT Initrd M2)`)
- **Zero-Driver Verification:** `lsmod | grep ^nvidia` returned `0` modules; `efivarfs` mounted `ro` (zero UEFI NVRAM / SPI flash touch); `BIND_VFIO_SAFE: PASS` (`bdf=000f:01:00.0`, `drv=vfio-pci`, `disable_idle_d3=Y`, `reset_method=<empty>`, `group=/dev/vfio/20`)
- **Historical GPU Anchor Verdicts (`2026-11-29`, 2026-11-28 Audit Standard):**
  - `verdict: FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `gemm_shape=16x8x128`, `ctas=48`, `warps=384`, `payload_bytes=68719476736`, `tflops=990.24`, `hi_va=0x0000001ffffff000`)
  - `microkernel_probe_verdict: MICROKERNEL_SASS_PASS` (`M16` `marker=0x16c0ffee`, `neg_ctrl=0`, `fault_st=0`)
  - `XID_DELTA=0` (`XID0=0`, `XID1=0`, fail-closed `sudo -n dmesg`, `DMESG_BASE=1498`, `DMESG_AFTER=1498`)
  - `DMESG_FAULTS=0` (`0` SMMU/IOMMU faults, `0` FLR, `0` Secondary Bus Resets)
- **2026-11-30 Grace CPU Run Scope (`HOST-VERIFIED`) & GB10 Live Re-Run Preflight:**
  - Tracks 5–14 and the `62,046`-certificate Wave 3 Pure-Omega Math Collider sweep ran exclusively on Spark Grace ARMv9 cores `2–19` (`taskset -c 2-19 nice -n 10`, `21.86 ms` on Spark, `31.45 ms` on Apple Silicon) with **zero Wolfram calls** for Waves 2–3.
  - Read-only GB10 preflight (`scripts/run_wave2_gb10_preflight.sh`): `WAVE2_GB10_LIVE_TOMOGRAPHY STATUS BLOCKED_HARDWARE vfio_holder_pid=204084 zero_touch_honored=1 efivars_ro=yes nvidia_mods=0`. Live `384`-configuration GB10 re-run for Rung 2A remains `BLOCKED_HARDWARE` until active VFIO PID `204084` releases `/dev/vfio/20`.

---

## 2. Fourteen-Track Exact Algebraic & Millennium Math Collider Gate (`15/15` Positive PASS, `15/15` Negative REJECTED)

- `TRACK1_MATMUL_4X4`: Strassen-squared rank-49 passes `4,096/4,096` Brent equations (`0` errs); corrupt-`W` neg ctrl rejected (`16` errs); `hunt 20000` passed with `0` Brent invariant errors (`docs/evidence/hunt.tsv`).
- `TRACK2_PQ_MLKEM_3329`: `3,329/3,329` 3-nibble exact reconstruction; `256 × 15 × 15 = 57,600 < 2^24` FP32 headroom; unsigned Barrett `m = 20158` PASS; signed Kyber `m = 20159` neg ctrl rejected at `x = 11,078,911`.
- `TRACK2_PQ_MLDSA_8380417`: Shift-13 reduction exact (`0` errs); wrong shift-12 neg ctrl rejected (`64/64` errs).
- `TRACK3_OPT_4BYTE_CARRY`: Exact 512-bit gradient conservation `∑ g = Q·W + R` (`4,096` steps); naive quantized SGD neg ctrl rejected.
- `TRACK4_YM_INV4_POLEFREE`: Flow-smeared denominator `D >= 50000` PASS; bare `ADJ_PLAQ_S0` pole at `beta=2.30` rejected.
- `TRACK5_NS_AUDUSSE_WB` (`EXP-NS-01`): Exact integer Audusse–Bouchut hydrostatic reconstruction gives `0` net force across emergent dry obstacle (`b=950 > eta=700`), `0` mass drift, and `>4×` UV checkerboard damping; naive raw `eta_R - eta_L` + unstable centered stencil neg ctrl rejected (`2` errs).
- `TRACK6_YM_CROSSOVER_IV` (`EXP-YM-02`): `64`-box contiguous outward-rounded interval RG cover on `beta in [2.20, 2.60]` (`R_hi < 0.92 < 1.0`, `denom_lo >= 0.05`) PASS; gapped cover + UV pole neg ctrl rejected (`3` errs). Refined to `50,000` contiguous boxes (`docs/evidence/millennium.tsv`).
- `TRACK7_PNP_RUP_UNSAT` (`EXP-PNP-03`): Pure-OM-2 Reverse Unit Propagation (`RUP`) UNSAT checker verifies `10`-step refutation of `PHP(4,3)` (`22` base clauses, `12` vars) to `{}` (`0` errs); forged non-implied shortcut clause rejected (`1` err).
- `TRACK8_GEO_DELSARTE_LP` (`EXP-GEO-04`): Degree-4 Delsarte polynomial `P(t) = 2(t+1)(2t+1)^2(2t-1) = 6 T_0 + 12 T_1 + 10 T_2 + 6 T_3 + 2 T_4` passes non-positivity on `[-1, 1/2]` and sharp `d=2` kissing bound `P(1)/c_0 = 6` (`0` errs); fake `N <= 5` bound (`c_0 = 8`) rejected (`224` errs).
- `TRACK9_YM_5D_TOMO` (`EXP-YM-2A`, Wave 2 — Pure-OM Math Collider): Ingests real GB10-measured `32^4 -> 16^4 -> 8^4 -> 4^4` (`k=3`, `beta=2.30`, straight `quarter=0` kernel) 5-operator Schwinger–Dyson couplings across `6` independent held-out seeds (`96` configs from `yang/evidence/check10_kernel_search/batch.vj6EFt`); verifies `49*10^8 < 3*40415^2`, contractive single seeds (`seed-103`, `seed-201`, `seed-204` `< 1.0`), pooled 96-config mean (`< 0.20`) and 1-SE 5D confidence box (`< 0.95 < 1.0`), and Stop/Pivot variance gate catching noisy `seed-202` (`> 2.0`); naive 1D fundamental-only projection neg ctrl rejected (`1` err).
- `TRACK10_NS_AXISYM` (`EXP-NS-2B`, Wave 2 — Pure-OM Math Collider): 16-shell 3D axisymmetric cylindrical radial swirl finite-volume scheme (`0` angular momentum drift over `64` steps, zero axis leak at `r=0`) + exact integer cleared-denominator Constantin–Lax–Majda self-similar blowup profile (`alpha=1, c=-2`, `161/161` points exact `0` residual); unweighted Cartesian radial update + steady-state `alpha=0` ansatz neg ctrl rejected (`159` errs).
- `TRACK11_PNP_LRAT_MCSP` (`EXP-PNP-2C`, Wave 2 — Pure-OM Math Collider): Zero-search linear-time Pure-OM `LRAT` verifier checks `41`-step / `676`-hint refutation of `PHP(5,4)` (`45` base clauses, `20` vars) to `{}` + exhaustive `n=4` `B_2` circuit collider (`70` 1-gate, `526` 2-gate, `3,000` 3-gate circuits: exact `size=3` for `PARITY_4`/`BENT_4`, certified `size >= 4` for `POPCOUNT2_4`/`MOD3_4`/`MAJ4`); 1-hint-mutated LRAT stream + false 2-gate `PARITY_4` claim neg ctrl rejected (`37` errs).
- `TRACK12_GEO_HIGHD` (`EXP-GEO-2D`, Wave 2 — Pure-OM Math Collider): Pure-OM exact integer 3-term Gegenbauer recurrence dual-oracle verifies `d=3` (`N(3) <= 13`), `d=4` (`N(4) <= 25` via `30,000`-box adaptive outward-rounded interval Horner + `10`-pt Chebyshev-$U$ identity), `d=8` $E_8$ sharp `N(8) = 240`, and `d=24` Leech sharp `N(24) = 196,560` (`0` errs); fake `N(8) <= 239` (`c_0 = 253`) neg ctrl rejected (`8` errs).
- `TRACK13_NS_2D_AXISYM` (`EXP-NS-3B`, Wave 3 — Pure-OM Math Collider): `8×8` 2D axisymmetric `(r,z)` cylindrical finite-volume swirl-vorticity mesh (`0` angular momentum drift over `32` steps, odd-$z$ equatorial symmetry preserved over `16` steps) + exact discrete 2D cylindrical Poisson operator (`64/64` cells exact `0` residual, positive Dirichlet energy `-<psi, A psi> > 0`); unweighted radial update + perturbed `psi(3,3)` neg ctrl rejected (`6` errs).
- `TRACK14_PNP_PHP65_MCSP5` (`EXP-PNP-3C`, Wave 3 — Pure-OM Math Collider): Zero-search linear-time Pure-OM `LRAT` verifier checks `206`-step / `4,906`-hint refutation of `PHP(6,5)` (`81` base clauses, `30` vars) to `{}` + exhaustive `n=5` 3-gate `B_2` circuit collider over 32-bit truth tables (certifies `PARITY_5`, `MAJ5`, `POPCOUNT2_5`, `MOD3_5` unreachable in `<= 3` `B_2` gates, plus explicit 4-gate XOR witness for `PARITY_5`); corrupted first LRAT hint + false 3-gate `PARITY_5` claim neg ctrl rejected (`184` errs).

---

## 3. Lean 4 Permanent Sealer (`proofs/RefinerySeal.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- **Exact `#print axioms` output (`37/37` theorems — `27` positive + `10` formal Lean broken-model refutations):**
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
  - `'RefinerySeal.ym_w2_coeff_bound_exact' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.ym_5d_collar_dominates_1d' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ym_1d_projection_unsound_refuted' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ns_axisym_cylindrical_flux_conserves' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ns_clm_self_similar_exact' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ns_clm_wrong_exponent_refuted' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.lrat_hint_chain_and_mcsp_bound' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.lrat_bad_hint_refuted' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.delsarte_e8_and_leech24_kissing' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.delsarte_e8_fake_239_refuted' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ns_2d_axisym_flux_conserves' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ns_2d_cyl_dirichlet_energy_nonneg' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.ns_2d_unweighted_radial_leak_refuted' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.lrat_3step_hint_chain_sound' does not depend on any axioms` (`[]`)
  - `'RefinerySeal.mcsp_n5_parity5_lower_bound_and_witness' depends on axioms: [propext, Quot.sound]`
  - `'RefinerySeal.mcsp_n5_parity5_3gate_refuted' depends on axioms: [propext, Quot.sound]`
- **Broken-model negative controls (`broken_model_controls`):** `15/15` runtime controls rejected in `docs/evidence/selftest.tsv`, `6/6` `OMSC01` capsule controls (`rc=61..66`) enforced in `docs/evidence/wave3.tsv`, plus `10/10` formal Lean 4 broken-model negative controls refuted (`naive_dry_pillar_kick_refuted`, `ym_gapped_cover_refuted`, `forged_rup_step_refuted`, `delsarte_fake_bound_refuted`, `ym_1d_projection_unsound_refuted`, `ns_clm_wrong_exponent_refuted`, `lrat_bad_hint_refuted`, `delsarte_e8_fake_239_refuted`, `ns_2d_unweighted_radial_leak_refuted`, `mcsp_n5_parity5_3gate_refuted`).

---

## 4. Verification

```sh
sh scripts/run_millennium_suite.sh both 50000
omega-inspector verify-capsule docs/evidence/millennium_wave3.omp
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
```
