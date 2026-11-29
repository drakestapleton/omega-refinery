# omega-refinery

**A 24/7 Pure-OM-2 Formula & Kernel Refinery: turning electricity on a single DGX Spark directly into permanently proven math and chip kernels — with zero C, zero `gcc`, zero CUDA, zero `nvidia.ko`, zero custom `.ko`, and zero AI hallucination risk.**

---

## What This Unlocks For You

Think of `omega-refinery` as an **automated gold refinery for math and silicon kernels**. Normal AI search fails on chip kernels, cryptography, and mathematical physics because `99%` right is useless. `omega-refinery` targets **"hard to find, instant to check"** prizes:

1. **Stage 1 — Driverless Blackwell GB10 GPU Anchor (`omega-vfio-compute 64 --hold`):** Holds `64 GiB` over Linux `vfio-pci` + ARM SMMUv3 with **`0` `nvidia*` kernel modules**, **`0` custom `.ko`**, **`990.24 TFLOP/s`**, **`XID_DELTA=0`**, and **`DMESG_FAULTS=0`**.
2. **Stage 2 — 512-Bit Exact Pure-OM-2 Filter (`omega-refinery`):** A `29,488`-byte static AArch64 ELF compiled exclusively by pinned `omc` (`28fca13d...`) that filters every candidate in exact 512-bit integer arithmetic with zero floating-point tolerance (`5/5` positive controls PASS, `5/5` broken-model negative controls REJECTED).
3. **Stage 3 — Lean 4 Permanent Sealer (`proofs/RefinerySeal.lean`):** Locks every surviving identity into a pure Lean 4 core proof (`11/11` theorems, `sorry_count: 0`, `native_decide_count: 0`, strictly standard core axioms).

---

## Four Discovery Tracks

| Track | Prize / Target | Exact 512-Bit Filter & Negative Control | Lean 4 Seal (`proofs/RefinerySeal.lean`) |
|---|---|---|---|
| **Track 1 — $4 \times 4$ Matmul Rank `< 49`** | Beat 1969 Strassen-squared (`49` muls, `4,096` Brent equations) over $\mathbb{Z}$ (not mod-2 XOR) using tiny shifts `[-2, +2]` | Moosbauer–Poole `+1` plus-transition (`49 → 50..52`) + signed-collinear (`±1`) flips + collinear pair merge (`R → R-1`); corrupt-$W$ neg ctrl rejected (`16` errs); `222/222` live `100,000`-step waves (`22.2M` steps) `0` errors | `strassen_2x2_exact`, `flip_move_exact`, `moosbauer_poole_plus_exact`, `strassen_4x4_rank49_lt_naive` |
| **Track 2A — NIST ML-KEM (`q = 3,329`) 4-Bit Tensor Core** | Exact 3-nibble 4-bit packing (`256 × 15 × 15 = 57,600 < 2^24`, `291×` FP32 headroom) + minimal-cycle unsigned Barrett stencil | **Caught real bug on Run 1:** signed Kyber `m = 20159` underflows at unsigned `x = 11,078,911`; unsigned `m = 20158` (`floor(2^26/3329)`) passes `100%` | `mlkem_3329_three_nibble_reconstruct`, `mlkem_fp32_exact_headroom`, `mlkem_3329_pow12_mod`, `mlkem_3329_unsigned_barrett_exact` |
| **Track 2B — NIST ML-DSA (`q = 8,380,417`)** | Exact fast shift-add reduction (`2^23 ≡ 2^13 - 1 mod 8380417`) | Shift-13 exact (`0` errs); wrong shift-12 neg ctrl rejected (`64/64` errs) | `mldsa_8380417_shift_add_congruent` |
| **Track 3 — 4-Byte Carry-Accumulator Optimizer** | Replace `16`-byte AdamW state with `4`-byte exact integer carry-accumulator (`16`-bit weight + `16`-bit signed carry) | Exact gradient mass conservation `∑ g = Q·W + R` across `4,096` sub-LSB steps; naive quantized SGD neg ctrl rejected | `carry_opt_step_conserves` |
| **Track 4 — 4D Yang–Mills `INV-4` Falsifier** | Kill bad inequalities and strong-coupling poles in milliseconds before Lean 4 proof effort on `phaseMeasure` & `EnergyMomentumMeasure` | Flow-smeared margin `D >= 50000` PASS; bare `ADJ_PLAQ_S0` pole at `beta = 2.30` rejected | `ym_inv4_pole_free` |

---

## Honest Scope: What Is NOT Found / NOT Wired Yet

- **Integer $4 \times 4$ rank `< 49` scheme:** `NOT FOUND YET` — the 24/7 Moosbauer–Poole hunter is actively running on `spark-b87b` (`22.2M+` verified steps with `0` Brent equation errors so far).
- **GPU-side SM121 $4 \times 4$ batch kernel attachment:** `omega-vfio-compute 64 --hold` is live and verified (`990.24 TFLOP/s`, `XID_DELTA=0`, `0` `nvidia*` modules); the current 24/7 loop runs the exact 512-bit walker on Grace ARMv9 cores `2–19` while the SM121 batch kernel attaches next.

---

## Verify It Yourself Today

```sh
git clone https://interplane.io/drakestapleton/omega-refinery.git
cd omega-refinery
shasum -a 256 -c docs/evidence/SHA256SUMS.txt
lean proofs/RefinerySeal.lean
```

Build and run on DGX Spark AArch64 (requires pinned `omc` `28fca13d...`):

```sh
sh scripts/refinery_24x7.sh verify 20000   # build + 5/5 pos + 5/5 neg + hunt + Lean 4 seal
sh scripts/refinery_24x7.sh daemon 100000  # launch 24/7 daemon loop (cores 2-19, nice 10)
```

---

## Repository Layout

- `src/refinery_u512.om` — Pure seeded OM-2 512-bit exact integer & modular arithmetic engine.
- `src/refinery_tracks.om` — All 4 tracks (Moosbauer–Poole $4 \times 4$ flip-graph walker, NIST ML-KEM `3329` / ML-DSA `8380417` stencils, 4-byte carry optimizer, Yang–Mills `INV-4` falsifier).
- `src/refinery_main.om` — Pure-OM-2 static ELF CLI (`selftest`, `hunt <rounds>`).
- `proofs/RefinerySeal.lean` — 11-theorem Lean 4 permanent sealer (`0` sorry, `0` native_decide, standard core axioms).
- `scripts/refinery_24x7.sh` — Spark build, verification, Lean 4 seal, and 24/7 daemon launcher.
- `scripts/refinery_vfio_cutover.sh` — Driverless VFIO M2 cutover (`0` `nvidia*` modules, `efivarfs ro`, `omega-vfio-compute 64 --hold`).
- `docs/evidence/RECEIPT.md` & `docs/evidence/SHA256SUMS.txt` — 2026-11-28 audit-clean hardware & Lean 4 receipts.

## License

Licensed under **Apache-2.0 WITH LLVM-exception** (`LICENSE`), with trademark notice in `NOTICE`.
