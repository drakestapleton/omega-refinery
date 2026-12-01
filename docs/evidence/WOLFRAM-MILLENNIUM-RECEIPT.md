# Wolfram Symbolic Verification Receipt — `omega-refinery` Millennium Tracks (`Tracks 5–8`)

- **Date:** `2026-11-30`
- **Oracle:** Wolfram Language Kernel (`WolframLanguageEvaluator`)
- **Scope:** Exact algebraic, interval, proof-complexity, and duality constants for Tracks 5–8 (`EXP-NS-01`, `EXP-YM-02`, `EXP-PNP-03`, `EXP-GEO-04`)

| Track | Experiment ID | Verified Exact Identity / Result | Negative Control Confirmed |
|---|---|---|---|
| **Track 5** | `EXP-NS-01` (Navier–Stokes / Hydrodynamic Well-Balanced Stencil) | Audusse–Bouchut hydrostatic reconstruction across emergent dry obstacle `(hL=600, bL=100, hC=500, bC=200, hR=0, bR=950)`: net residual = **`0`** (exact) | Naive raw `etaR - etaL` kick = **`+250`** (spurious non-zero shock off dry rock) |
| **Track 6** | `EXP-YM-02` (4D Yang–Mills Crossover Interval RG) | `64` contiguous outward-rounded sub-intervals covering `beta in [2.20, 2.60]` at scale `10^6`: `R_hi in [702126, 725690] < 1,000,000` (strict contraction across every box, zero Monte Carlo gap) | Gapped cover & un-smeared UV collar rejected |
| **Track 7** | `EXP-PNP-03` (P vs NP / Proof-Complexity RUP UNSAT) | `PHP(4,3)`: `22` base CNF clauses (`4` pigeon + `18` hole-exclusivity) over `12` variables; `10`-step ordered RUP refutation ending in `{}` (`php43_rupAllTrue = True`) | Forged shortcut `{-v[0,0]}` directly on base CNF returns `php43_forgedRupMustBeFalse = False` |
| **Track 8** | `EXP-GEO-04` (Discrete Geometry / Delsarte Kissing Bound `d=2`) | `P(t) = 2(t + 1)(2t + 1)^2(2t - 1) = 16t^4 + 24t^3 + 4t^2 - 6t - 2 = 6 T_0 + 12 T_1 + 10 T_2 + 6 T_3 + 2 T_4`; all coefficients `>= 0`; `max_{[-1, 1/2]} P(t) = 0`; `P(1)/c_0 = 36/6 = 6` | Fake `N <= 5` bound forces `P(t) > 0` on `[-1, 1/2]` or negative Chebyshev coefficient |
