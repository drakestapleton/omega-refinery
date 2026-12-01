# omega-refinery

**A 24/7 Pure-OM-2 Formula, Kernel & Millennium Experiment Refinery: turning electricity on a single DGX Spark or Apple Silicon machine into Wolfram-checked, exact-integer-filtered, Lean-4-sealed mathematical certificates — with zero C, zero `gcc`, zero CUDA, zero `nvidia.ko`, zero custom `.ko`, and zero AI hallucination risk.**

---

## What This Unlocks For You

Think of `omega-refinery` as an **automated gold refinery for math and silicon kernels**. Normal AI search fails on chip kernels, cryptography, PDEs, and mathematical physics because `99%` right is useless. `omega-refinery` targets **"hard to find, instant to check"** prizes:

1. **Stage 1 — Driverless Blackwell GB10 GPU Anchor (`omega-vfio-compute 64 --hold`):** Holds `64 GiB` (`workload_kind=gemm`, `payload_bytes=68719476736`) over Linux `vfio-pci` + ARM SMMUv3 with **`0` `nvidia*` kernel modules**, **`0` custom `.ko`**, **`990.24 TFLOP/s`** (`FULL_WORKLOAD_GPU_PASS`), **`XID_DELTA=0`**, and **`DMESG_FAULTS=0`**.
2. **Stage 2 — 8-Track Exact 512-Bit & Outward-Rounded Interval Pure-OM-2 Filter (`omega-refinery`):** A `45,756`-byte static zero-libc AArch64 ELF compiled exclusively by pinned `omc` (`28fca13d...`) with bit-exact Apple Silicon Mach-O parity (`9/9` positive controls PASS, `9/9` broken-model negative controls REJECTED, `50,010`-certificate Millennium sweep in `5.64 ms`).
3. **Stage 3 — Lean 4 Permanent Sealer (`proofs/RefinerySeal.lean`):** Locks every surviving identity into a pure Lean 4 core proof (`21/21` theorems, `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `4/4` formal Lean broken-model negative controls refuted).

---

## Eight Discovery & Experiment Tracks

| Track | Experiment / Target | Exact 512-Bit / Interval Filter & Negative Control | Lean 4 Seal (`proofs/RefinerySeal.lean`) |
|---|---|---|---|
| **Track 1 — $4 \times 4$ Matmul Rank `< 49`** | Beat 1969 Strassen-squared (`49` muls, `4,096` Brent equations) over $\mathbb{Z}$ | Moosbauer–Poole `+1` plus-transition + signed-collinear flips + pair merge; corrupt-$W$ neg ctrl rejected (`16` errs) | `strassen_2x2_exact`, `flip_move_exact`, `moosbauer_poole_plus_exact`, `strassen_4x4_rank49_lt_naive` |
| **Track 2A — NIST ML-KEM (`q = 3,329`)** | Exact 3-nibble 4-bit packing + unsigned Barrett stencil | Unsigned `m = 20158` passes `100%`; signed Kyber `m = 20159` neg ctrl rejected at `x = 11,078,911` | `mlkem_3329_three_nibble_reconstruct`, `mlkem_fp32_exact_headroom`, `mlkem_3329_pow12_mod`, `mlkem_3329_unsigned_barrett_exact` |
| **Track 2B — NIST ML-DSA (`q = 8,380,417`)** | Exact fast shift-add reduction (`2^23 ≡ 2^13 - 1 mod 8380417`) | Shift-13 exact (`0` errs); wrong shift-12 neg ctrl rejected (`64/64` errs) | `mldsa_8380417_shift_add_congruent` |
| **Track 3 — 4-Byte Carry Optimizer** | Replace `16`-byte AdamW state with `4`-byte exact integer carry-accumulator | Exact gradient mass conservation `∑ g = Q·W + R` across `4,096` sub-LSB steps; naive SGD neg ctrl rejected | `carry_opt_step_conserves` |
| **Track 4 — 4D Yang–Mills `INV-4` Falsifier** | Kill bad inequalities and strong-coupling poles before proof effort | Flow-smeared margin `D >= 50000` PASS; bare `ADJ_PLAQ_S0` pole at `beta = 2.30` rejected | `ym_inv4_pole_free` |
| **Track 5 (`EXP-NS-01`) — Navier–Stokes / Hydrodynamic Well-Balanced Stencil** | Eliminate fake grid blow-ups (UV checkerboard & dry-obstacle pressure kicks) | Exact integer Audusse–Bouchut + Rusanov: `0` Lake-at-Rest force across dry rock (`b=950 > eta=700`), `0` mass drift, `>4×` UV damping; naive centered neg ctrl rejected (`2` errs) | `audusse_lake_at_rest_exact`, `conservative_flux_telescopes_4`, `naive_dry_pillar_kick_refuted` |
| **Track 6 (`EXP-YM-02`) — 4D Yang–Mills Crossover Interval RG** | Zero-Monte-Carlo outward-rounded interval cover across finite crossover `beta in [2.20, 2.60]` | `64`-box gate + `50,000`-box sweep (`R_hi < 0.92 < 1.0`, zero gaps); gapped cover + UV pole neg ctrl rejected (`3` errs) | `ym_contiguous_cover_contractive`, `ym_gapped_cover_refuted` |
| **Track 7 (`EXP-PNP-03`) — P vs NP / Proof-Complexity RUP UNSAT** | Zero-trust Reverse Unit Propagation (`RUP`) UNSAT verifier for circuit/pigeonhole lower bounds | Verifies `10`-step RUP refutation of `PHP(4,3)` (`22` base clauses) to `{}`; forged non-implied shortcut neg ctrl rejected (`1` err) | `rup_step_preserves_unsat`, `forged_rup_step_refuted` |
| **Track 8 (`EXP-GEO-04`) — Discrete Geometry / Delsarte Dual Bounds** | Exact integer Chebyshev/SDP dual kissing-number certificates (`d=2`, `N <= 6`) | Wolfram-verified `2(t+1)(2t+1)^2(2t-1) = 6 T_0 + 12 T_1 + 10 T_2 + 6 T_3 + 2 T_4 <= 0` on `[-1, 1/2]`; fake `N <= 5` bound neg ctrl rejected (`224` errs) | `delsarte_kissing_duality_bound`, `delsarte_d2_poly_nonpos`, `delsarte_fake_bound_refuted` |

---

## Honest Scope: What Is NOT Proved / NOT Wired Yet

- **Integer $4 \times 4$ rank `< 49` scheme:** `NOT FOUND YET` — the Moosbauer–Poole walker runs continuously on Spark Grace cores `2–19` with `0` Brent equation errors.
- **Millennium asymptotic continuum / $\forall n$ walls:** Tracks 5–8 certify **exact finite-dimensional stencils, finite crossover interval boxes, finite RUP refutations, and finite-dimension Delsarte bounds**; unconditional infinite-volume continuum Yang–Mills ($a \to 0$), 3D unbounded Navier–Stokes smoothness, and asymptotic $\text{P} \neq \text{NP}$ remain open mathematical frontiers outside finite certificate sweeps.
- **GB10 SM121 GPU offload for Tracks 5–8:** `NOT_RUN` (Tracks 5–8 verified `HOST-VERIFIED` on Apple Silicon ARM64 + Spark Grace ARMv9 cores `2–19`).

---

## Verify & Run Experiments Today (1 Command)

```sh
# Clone from GitHub mirror (or Interplane canonical store spark:git/omega-refinery.git):
git clone https://github.com/drakestapleton/omega-refinery.git
cd omega-refinery

# 1. Run all 8 tracks locally on Apple Silicon Mach-O (9/9 POS + 9/9 NEG + 50k sweep)
sh scripts/run_millennium_suite.sh local 50000

# 2. Run on DGX Spark Grace cores 2-19 + 21-theorem Lean 4 seal + bit-exact parity check
sh scripts/run_millennium_suite.sh both 50000

# 3. Verify immutable SHA-256 evidence checksums
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
```

---

## Repository Layout

- `src/refinery_u512.om` — Pure seeded OM-2 512-bit exact integer & modular arithmetic engine.
- `src/refinery_tracks.om` — Tracks 1–4 (Moosbauer–Poole $4 \times 4$ flip-graph walker, NIST ML-KEM `3329` / ML-DSA `8380417` stencils, 4-byte carry optimizer, Yang–Mills `INV-4` falsifier).
- `src/refinery_millennium.om` — Tracks 5–8 (`EXP-NS-01`, `EXP-YM-02`, `EXP-PNP-03`, `EXP-GEO-04` + multi-round sweep).
- `src/refinery_main.om` — Pure-OM-2 CLI (`selftest`, `hunt [rounds]`, `millennium [rounds]`).
- `proofs/RefinerySeal.lean` — 21-theorem Lean 4 permanent sealer (`0` sorry, `0` native_decide, standard core axioms, `4` formal broken-model refutations).
- `scripts/run_millennium_suite.sh` — 1-command Apple Silicon + Spark cross-platform experiment runner.
- `scripts/refinery_24x7.sh` — Spark build, verification, Lean 4 seal, and 24/7 daemon launcher.
- `docs/evidence/` — `RECEIPT.md`, `WOLFRAM-MILLENNIUM-RECEIPT.md`, `selftest.tsv`, `millennium.tsv`, `hunt.tsv`, `lean_seal.log`, and `SHA256SUMS.txt`.

## License

Licensed under **Apache-2.0 WITH LLVM-exception** (`LICENSE`), with trademark notice in `NOTICE`.
