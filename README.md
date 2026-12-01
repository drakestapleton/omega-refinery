# omega-refinery

**A 24/7 Pure-OM-2 Formula, Kernel & Millennium Math Collider (`v0.4.0`): turning electricity on a single DGX Spark or Apple Silicon machine into self-verifying, exact-integer-filtered, `OMSC01`-sealed, Lean-4-proved mathematical certificates — with zero Wolfram (Waves 2–3), zero C, zero `gcc`, zero CUDA, zero `nvidia.ko`, zero custom `.ko`, and zero AI hallucination risk.**

---

## What This Unlocks For You

Think of `omega-refinery` as an **automated gold refinery and math collider for silicon kernels and Millennium-class frontier problems**. Normal AI search fails on chip kernels, cryptography, PDEs, and mathematical physics because `99%` right is useless. `omega-refinery` targets **"hard to find, instant to check"** prizes:

1. **Stage 1 — Driverless Blackwell GB10 GPU Anchor (`omega-vfio-compute 64 --hold`):** Holds `64 GiB` (`workload_kind=gemm`, `gemm_shape=16x8x128`, `payload_bytes=68719476736`) over Linux `vfio-pci` + ARM SMMUv3 with **`0` `nvidia*` kernel modules**, **`0` custom `.ko`**, **`990.24 TFLOP/s`** (`FULL_WORKLOAD_GPU_PASS`), **`XID_DELTA=0`**, and **`DMESG_FAULTS=0`**.
2. **Stage 2 — 14-Track Pure-OM-2 Dual-Oracle Math Collider & `OMSC01` Capsule Sealer (`omega-refinery`):** A `105,280`-byte static zero-libc AArch64 ELF compiled exclusively by pinned `omc` (`28fca13d...`) with bit-exact Apple Silicon Mach-O parity (`15/15` positive controls PASS, `15/15` broken-model negative controls REJECTED, `62,046`-certificate Wave 3 sweep in `21.86 ms` on Spark / `31.45 ms` on MacBook, sealing a `672`-byte Goldilocks $\mathbb{F}_p$ `OMSC01` capsule `docs/evidence/millennium_wave3.omp` verified by `omega-inspector verify-capsule`).
3. **Stage 3 — Lean 4 Permanent Sealer (`proofs/RefinerySeal.lean`):** Locks every surviving identity into a pure Lean 4 core proof (`37/37` theorems, `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `10/10` formal Lean broken-model negative controls refuted).

---

## Fourteen Discovery & Millennium Collider Tracks (`v0.4.0`)

| Track | Experiment / Target | Pure-OM Exact / Interval Filter & Negative Control | Lean 4 Seal (`proofs/RefinerySeal.lean`) |
|---|---|---|---|
| **Track 1 — $4 \times 4$ Matmul Rank `< 49`** | Beat 1969 Strassen-squared (`49` muls, `4,096` Brent equations) over $\mathbb{Z}$ | Moosbauer–Poole `+1` plus-transition + signed-collinear flips + pair merge; corrupt-$W$ neg ctrl rejected (`16` errs) | `strassen_2x2_exact`, `flip_move_exact`, `moosbauer_poole_plus_exact`, `strassen_4x4_rank49_lt_naive` |
| **Track 2A — NIST ML-KEM (`q = 3,329`)** | Exact 3-nibble 4-bit packing + unsigned Barrett stencil | Unsigned `m = 20158` passes `100%`; signed Kyber `m = 20159` neg ctrl rejected at `x = 11,078,911` | `mlkem_3329_three_nibble_reconstruct`, `mlkem_fp32_exact_headroom`, `mlkem_3329_pow12_mod`, `mlkem_3329_unsigned_barrett_exact` |
| **Track 2B — NIST ML-DSA (`q = 8,380,417`)** | Exact fast shift-add reduction (`2^23 ≡ 2^13 - 1 mod 8380417`) | Shift-13 exact (`0` errs); wrong shift-12 neg ctrl rejected (`64/64` errs) | `mldsa_8380417_shift_add_congruent` |
| **Track 3 — 4-Byte Carry Optimizer** | Replace `16`-byte AdamW state with `4`-byte exact integer carry-accumulator | Exact gradient mass conservation `∑ g = Q·W + R` across `4,096` sub-LSB steps; naive SGD neg ctrl rejected | `carry_opt_step_conserves` |
| **Track 4 — 4D Yang–Mills `INV-4` Falsifier** | Kill bad inequalities and strong-coupling poles before proof effort | Flow-smeared margin `D >= 50000` PASS; bare `ADJ_PLAQ_S0` pole at `beta = 2.30` rejected | `ym_inv4_pole_free` |
| **Track 5 (`EXP-NS-01`) — Navier–Stokes / Audusse–Bouchut** | Eliminate fake grid blow-ups (UV checkerboard & dry-obstacle pressure kicks) | Exact integer Audusse–Bouchut + Rusanov: `0` Lake-at-Rest force across dry rock (`b=950 > eta=700`), `0` mass drift, `>4×` UV damping; naive centered neg ctrl rejected (`2` errs) | `audusse_lake_at_rest_exact`, `conservative_flux_telescopes_4`, `naive_dry_pillar_kick_refuted` |
| **Track 6 (`EXP-YM-02`) — 4D Yang–Mills Crossover Interval RG** | Zero-Monte-Carlo outward-rounded interval cover across finite crossover `beta in [2.20, 2.60]` | `64`-box gate + `50,000`-box sweep (`R_hi < 0.92 < 1.0`, zero gaps); gapped cover + UV pole neg ctrl rejected (`3` errs) | `ym_contiguous_cover_contractive`, `ym_gapped_cover_refuted` |
| **Track 7 (`EXP-PNP-03`) — P vs NP / RUP UNSAT** | Zero-trust Reverse Unit Propagation (`RUP`) UNSAT verifier | Verifies `10`-step RUP refutation of `PHP(4,3)` (`22` base clauses) to `{}`; forged non-implied shortcut neg ctrl rejected (`1` err) | `rup_step_preserves_unsat`, `forged_rup_step_refuted` |
| **Track 8 (`EXP-GEO-04`) — Discrete Geometry / Delsarte `d=2`** | Exact integer Chebyshev/SDP dual kissing-number certificate (`d=2`, `N <= 6`) | `2(t+1)(2t+1)^2(2t-1) = 6 T_0 + 12 T_1 + 10 T_2 + 6 T_3 + 2 T_4 <= 0` on `[-1, 1/2]`; fake `N <= 5` bound neg ctrl rejected (`224` errs) | `delsarte_kissing_duality_bound`, `delsarte_d2_poly_nonpos`, `delsarte_fake_bound_refuted` |
| **Track 9 (`EXP-YM-2A`) — 32⁴ 5-Operator $S^3$ Tomography → 5D Interval RG** | Ingest real GB10 `32^4` `k=3` 5-operator couplings (`96` configs across `6` held-out seeds) | Exact `49*10^8 < 3*40415^2` + outward-rounded 5D $W_2$ mean (`<0.20`) & 1-SE box (`<0.95 < 1.0`), Stop/Pivot flags `seed-202` (`>2.0`); 1D collar-drop neg ctrl rejected (`1` err) | `ym_w2_coeff_bound_exact`, `ym_5d_collar_dominates_1d`, `ym_1d_projection_unsound_refuted` |
| **Track 10 (`EXP-NS-2B`) — 3D Axisymmetric Swirl & CLM Blowup** | Cylindrical angular momentum conservation + exact rational self-similar blowup profile | `16`-shell cylindrical flux (`0` drift over `64` steps, `r=0` axis exact) + CLM `alpha=1, c=-2` (`161/161` zero residual); Cartesian + `alpha=0` neg ctrl rejected (`159` errs) | `ns_axisym_cylindrical_flux_conserves`, `ns_clm_self_similar_exact`, `ns_clm_wrong_exponent_refuted` |
| **Track 11 (`EXP-PNP-2C`) — Linear-Time `LRAT` + `n=4` `B_2` `MCSP`** | Zero-search linear-time `LRAT` verifier on `PHP(5,4)` + exhaustive `n=4` circuit lower-bound collider | `41`-step / `676`-hint `PHP(5,4)` LRAT + exact `70`/`526`/`3,000` `B_2` circuits (`PARITY_4`/`BENT_4` exact `3`, `POPCOUNT2_4`/`MOD3_4`/`MAJ4` `>=4`); mutated hint + 2-gate claim rejected (`37` errs) | `lrat_hint_chain_and_mcsp_bound`, `lrat_bad_hint_refuted` |
| **Track 12 (`EXP-GEO-2D`) — Higher-Dim Gegenbauer Kissing (`d=3,4,8,24`)** | Pure-OM 3-term Gegenbauer recurrence dual-oracle across $d \in \{3, 4, 8, 24\}$ | Certifies `d=3` (`N<=13`), `d=4` (`N<=25`, `30,000`-box adaptive interval Horner), `d=8` $E_8$ sharp `240`, `d=24` Leech sharp `196,560`; fake `E_8 <= 239` neg ctrl rejected (`8` errs) | `delsarte_e8_and_leech24_kissing`, `delsarte_e8_fake_239_refuted` |
| **Track 13 (`EXP-NS-3B`) — 2D `(r,z)` Axisymmetric Swirl-Vorticity & Poisson** | 2D cylindrical `8×8` `(r,z)` swirl-vorticity conservation, odd-$z$ symmetry & exact discrete Poisson residual | `64`-cell cylindrical `(r,z)` flux (`0` mass drift over `32` steps, odd-$z$ preserved over `16` steps) + exact `0` Poisson residual & `-<psi, A psi> > 0`; unweighted radial + perturbed `psi` neg ctrl rejected (`6` errs) | `ns_2d_axisym_flux_conserves`, `ns_2d_cyl_dirichlet_energy_nonneg`, `ns_2d_unweighted_radial_leak_refuted` |
| **Track 14 (`EXP-PNP-3C`) — `PHP(6,5)` `LRAT` + `n=5` `B_2` `MCSP`** | Zero-search linear-time `LRAT` verifier on `PHP(6,5)` (`206` clauses, `4,906` hints) + exhaustive `n=5` 3-gate `B_2` collider | `206`-step / `4,906`-hint `PHP(6,5)` LRAT to `{}` + exhaustive `n=5` 3-gate `B_2` non-reachability (`PARITY_5`, `MAJ5`, `POPCOUNT2_5`, `MOD3_5` require `>=4` gates; explicit 4-gate XOR witness); corrupted hint + 3-gate `PARITY_5` neg ctrl rejected (`184` errs) | `lrat_3step_hint_chain_sound`, `mcsp_n5_parity5_lower_bound_and_witness`, `mcsp_n5_parity5_3gate_refuted` |

---

## Honest Scope: What Is NOT Proved / NOT Wired Yet

- **Integer $4 \times 4$ rank `< 49` scheme:** `NOT FOUND YET` — the Moosbauer–Poole walker runs continuously on Spark Grace cores `2–19` with `0` Brent equation errors.
- **Millennium asymptotic continuum / $\forall n$ walls:** Tracks 5–14 certify **exact finite-dimensional stencils, finite crossover/tomography interval boxes, finite `RUP`/`LRAT` refutations, exact finite-input `MCSP` lower bounds, and finite-dimension Delsarte/Gegenbauer kissing bounds**; unconditional infinite-volume continuum Yang–Mills ($a \to 0$), 3D unbounded Navier–Stokes smoothness, and asymptotic $\text{P} \neq \text{NP}$ remain open mathematical frontiers outside finite certificate sweeps.
- **Live GB10 `384`-config re-run for Track 9 (`EXP-YM-2A`):** `BLOCKED_HARDWARE` (`scripts/run_wave2_gb10_preflight.sh` reports `vfio_holder_pid=204084`, `zero_touch_honored=1`, `efivars_ro=yes`, `nvidia_mods=0`). Tracks 5–14 are `HOST-VERIFIED` on Apple Silicon ARM64 + Spark Grace ARMv9 cores `2–19`.

---

## Verify & Run Experiments Today (1 Command)

```sh
# Clone from GitHub mirror (or Interplane canonical store spark:git/omega-refinery.git):
git clone https://github.com/drakestapleton/omega-refinery.git
cd omega-refinery

# 1. Run all 14 tracks locally on Apple Silicon Mach-O (15/15 POS + 15/15 NEG + 62,046-cert Wave 3 + OMSC01 capsule)
sh scripts/run_millennium_suite.sh local 50000

# 2. Run on DGX Spark Grace cores 2-19 + 37-theorem Lean 4 seal + bit-exact TSV & OMSC01 capsule parity + GB10 preflight
sh scripts/run_millennium_suite.sh both 50000

# 3. Verify sealed 672-byte OMSC01 capsule and immutable SHA-256 evidence checksums
omega-inspector verify-capsule docs/evidence/millennium_wave3.omp
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
```

---

## Repository Layout

- `src/refinery_u512.om` — Pure seeded OM-2 512-bit exact integer & modular arithmetic engine.
- `src/refinery_tracks.om` — Tracks 1–4 (Moosbauer–Poole $4 \times 4$ flip-graph walker, NIST ML-KEM `3329` / ML-DSA `8380417` stencils, 4-byte carry optimizer, Yang–Mills `INV-4` falsifier).
- `src/refinery_millennium.om` — Wave 1 Tracks 5–8 (`EXP-NS-01`, `EXP-YM-02`, `EXP-PNP-03`, `EXP-GEO-04` + multi-round sweep).
- `src/refinery_wave2.om` — Wave 2 Tracks 9–12 (`EXP-YM-2A`, `EXP-NS-2B`, `EXP-PNP-2C`, `EXP-GEO-2D`) + canonical `672`-byte Goldilocks $\mathbb{F}_p$ `OMSC01` capsule builder & 6 red-team controls (`rc=61..66`).
- `src/refinery_wave3.om` — Wave 3 Tracks 13–14 (`EXP-NS-3B` 2D `(r,z)` axisymmetric swirl-vorticity & discrete Poisson operator, `EXP-PNP-3C` `PHP(6,5)` `LRAT` verifier & exhaustive `n=5` `B_2` 3-gate MCSP collider).
- `src/refinery_main.om` — Pure-OM-2 CLI (`selftest`, `hunt [rounds]`, `millennium [rounds]`, `wave2 [rounds]`, `wave3 [rounds]`, `caps`).
- `proofs/RefinerySeal.lean` — 37-theorem Lean 4 permanent sealer (`0` sorry, `0` native_decide, standard core axioms, `10` formal broken-model refutations).
- `scripts/run_millennium_suite.sh` — 1-command Apple Silicon + Spark cross-platform collider runner (with automatic `192.168.1.108` SSH fallback).
- `scripts/run_wave2_gb10_preflight.sh` — Read-only Spark GB10 VFIO/efivarfs preflight check (zero GPU touch).
- `scripts/refinery_24x7.sh` — Spark build, verification, Lean 4 seal, and 24/7 daemon launcher.
- `docs/evidence/` — `RECEIPT.md`, `WOLFRAM-MILLENNIUM-RECEIPT.md` (historical `v0.2.0`), `selftest.tsv`, `millennium.tsv`, `wave2.tsv`, `wave3.tsv`, `millennium_wave2.omp`, `millennium_wave3.omp`, `hunt.tsv`, `lean_seal.log`, and `SHA256SUMS.txt`.

## License

Licensed under **Apache-2.0 WITH LLVM-exception** (`LICENSE`), with trademark notice in `NOTICE`.
