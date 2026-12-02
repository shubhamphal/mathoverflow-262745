# Not Every Finite p-Group Is the F_p-Points of a Unipotent Algebraic Group (MathOverflow 262745)

This repository contains a complete, self-contained, unconditional Lean 4 formalization and
companion AMS LaTeX paper resolving in the negative
[MathOverflow question 262745](https://mathoverflow.net/questions/262745)
(*"Is every $p$-group the $\mathbb{F}_p$-points of a unipotent group"*, asked by David E Speyer on
February 21, 2017 and updated July 15, 2025) and
[MathOverflow question 69397](https://mathoverflow.net/questions/69397)
(*"p-groups as rational points of unipotent groups"*, asked by Georges on July 3, 2011).

## Main Results

Over a prime field `ZMod p`, an `n`-dimensional unipotent polynomial group law
(`Mathoverflow262745.IsUnipotentGroupLaw`) consists of polynomial multiplication and inversion maps
on `𝔸^n` defined over `ZMod p` that satisfy the group axioms and admit a common `p ^ k` exponent
over `AlgebraicClosure (ZMod p)` (equivalently, a smooth connected `n`-dimensional unipotent
algebraic group `G` over `𝔽_p`, which is automatically `𝔽_p`-split with `G ≅ 𝔸^n` as a pointed
`𝔽_p`-scheme; see Proposition 1.6 of `paper/mathoverflow_262745.pdf`). We prove:

1. **`Mathoverflow262745.not_unipotent_of_order16_class3`** (`Mathoverflow262745.lean#L8366`):
   no group `Γ` of order `16 = 2 ^ 4` and nilpotency class `3` (eliminating all three isomorphism
   types `D_16`, `SD_16`, and `Q_16`) occurs as the `ZMod 2`-points of any `4`-dimensional
   unipotent polynomial group law over `ZMod 2` (of arbitrary degree and arbitrary `2 ^ k`
   exponent).
2. **`Mathoverflow262745.dihedral16_not_unipotent`** (`Mathoverflow262745.lean#L8384`):
   `DihedralGroup 8` (the dihedral group `D_16` of order `16`) is not unipotently realizable over
   `ZMod 2`, confirming Speyer's conjecture.
3. **`Mathoverflow262745.dihedral8_unipotent_realizable`** (`Mathoverflow262745.lean#L8407`):
   sharpness at order `8 = 2 ^ 3` — `DihedralGroup 4` (`D_8`) is realized as the `ZMod 2`-points of
   the `3`-dimensional Heisenberg unipotent group `U_3` over `ZMod 2` (and Remark 1.7 of the paper
   records explicit realizations of all five groups of order `8`).
4. **`Mathoverflow262745.mathoverflow_262745`** (`Mathoverflow262745.lean#L8512`):
   not every finite group of order `p ^ n` occurs as the `ZMod p`-points of an `n`-dimensional
   unipotent algebraic group over `ZMod p`.

All 8,554 lines of `Mathoverflow262745.lean` depend on only 12 selective Mathlib imports and
compile with zero `sorry`, zero `decide` or `native_decide`, zero `maxHeartbeats` overrides, and
strictly the standard axioms `[propext, Classical.choice, Quot.sound]`.

## Repository Layout

- `Mathoverflow262745.lean` — complete self-contained formalization: Ore's additive polynomials,
  Lazard's `H^2(𝔾_a, 𝔾_a)` decomposition, Eulerian shuffle-functional `H^3(𝔾_a, 𝔾_a)` impossibility,
  `𝔽_2`-rational Burnside–Kolchin unitriangular embedding, strict central `𝔾_a`-tower normal form
  via Chevalley constructibility and Frobenius descent, Nullstellensatz plane-curve obstruction in
  dimension `4`, and all four main theorems (8,554 lines).
- `Challenge.lean`, `Solution.lean`, `comparator.json` — 90-line pure-Mathlib statement
  specification and `lake comparator` verification harness covering all four exported theorems.
- `paper/mathoverflow_262745.tex`, `paper/mathoverflow_262745.pdf` — self-contained AMS LaTeX
  manuscript aligned declaration-by-declaration with `Mathoverflow262745.lean`.
- `formalization.yaml` — Palomar schema `v0.4` metadata.

## Building and Verification

Using Lean `leanprover/lean4:v4.35.0-rc2` (specified in `lean-toolchain`):

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build
./scripts/verify-comparator.sh
ruby scripts/validate-formalization.rb
```

## Authors and License

- **Authors:** Shubham Milind Phal and Gemini (Google DeepMind)
- **License:** Apache-2.0 (see `LICENSE`)
