module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.SpecificGroups.Dihedral

@[expose] public section

namespace Mathoverflow262745

/-- Polynomial multiplication law in `n` affine coordinates over `ZMod p`. -/
abbrev MulPolynomial (p n : ℕ) :=
  Fin n → MvPolynomial (Fin n ⊕ Fin n) (ZMod p)

/-- Polynomial inversion law in `n` affine coordinates over `ZMod p`. -/
abbrev InvPolynomial (p n : ℕ) :=
  Fin n → MvPolynomial (Fin n) (ZMod p)

/-- Evaluation of a polynomial multiplication law over a commutative ring `K`. -/
def evalMul {p n : ℕ} {K : Type} [CommRing K] (coeff : ZMod p →+* K)
    (m : MulPolynomial p n) (x y : Fin n → K) : Fin n → K :=
  fun i => MvPolynomial.eval₂ coeff (Sum.elim x y) (m i)

/-- Evaluation of a polynomial inversion law over a commutative ring `K`. -/
def evalInv {p n : ℕ} {K : Type} [CommRing K] (coeff : ZMod p →+* K)
    (inv : InvPolynomial p n) (x : Fin n → K) : Fin n → K :=
  fun i => MvPolynomial.eval₂ coeff x (inv i)

/-- Iterated right multiplication `x ^ k` with respect to `identity` and `mul`. -/
def productPower {A : Type} (identity : A) (mul : A → A → A) (x : A) : ℕ → A
  | 0 => identity
  | k + 1 => mul (productPower identity mul x k) x

/-- An `n`-dimensional unipotent polynomial group law over `ZMod p`, tested on
`AlgebraicClosure (ZMod p)` with common `p`-power exponent. -/
def IsUnipotentGroupLaw {p n : ℕ} [Fact p.Prime]
    (m : MulPolynomial p n) (inv : InvPolynomial p n) : Prop :=
  let coeff := algebraMap (ZMod p) (AlgebraicClosure (ZMod p))
  let mul := evalMul coeff m
  let inverse := evalInv coeff inv
  (∀ x y z, mul (mul x y) z = mul x (mul y z)) ∧
  (∀ x, mul 0 x = x ∧ mul x 0 = x ∧
    mul (inverse x) x = 0 ∧ mul x (inverse x) = 0) ∧
  ∃ k : ℕ, ∀ x, productPower 0 mul x (p ^ k) = 0

/-- No finite group `Γ` of order `16 = 2^4` of nilpotency class greater than `2` occurs as the
`ZMod 2`-points of a `4`-dimensional unipotent algebraic group over `ZMod 2`. -/
theorem not_unipotent_of_order16_class3 (Γ : Type) [Group Γ]
    (hcls : ∃ x y z : Γ, x * (y * z * y⁻¹ * z⁻¹) ≠ (y * z * y⁻¹ * z⁻¹) * x) :
    ¬ ∃ (m : MulPolynomial 2 4) (inv : InvPolynomial 2 4),
      @IsUnipotentGroupLaw 2 4 ⟨Nat.prime_two⟩ m inv ∧
      ∃ e : Γ ≃ (Fin 4 → ZMod 2), ∀ x y,
        e (x * y) = evalMul (RingHom.id (ZMod 2)) m (e x) (e y) :=
  sorry

/-- Speyer's conjectured counterexample: `DihedralGroup 8` (`D_16`) is not the `ZMod 2`-points of
any `4`-dimensional unipotent algebraic group over `ZMod 2`. -/
theorem dihedral16_not_unipotent :
    ¬ ∃ (m : MulPolynomial 2 4) (inv : InvPolynomial 2 4),
      @IsUnipotentGroupLaw 2 4 ⟨Nat.prime_two⟩ m inv ∧
      ∃ e : DihedralGroup 8 ≃ (Fin 4 → ZMod 2), ∀ x y,
        e (x * y) = evalMul (RingHom.id (ZMod 2)) m (e x) (e y) :=
  sorry

/-- Sharpness in dimension `3`: `DihedralGroup 4` (`D_8`) is realized as the `ZMod 2`-points of
`U_3` over `ZMod 2`. -/
theorem dihedral8_unipotent_realizable :
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Nat.card (DihedralGroup 4) = 2 ^ 3 ∧
    ∃ (m : MulPolynomial 2 3) (inv : InvPolynomial 2 3),
      IsUnipotentGroupLaw m inv ∧
      ∃ e : DihedralGroup 4 ≃ (Fin 3 → ZMod 2), ∀ x y,
        e (x * y) = evalMul (RingHom.id (ZMod 2)) m (e x) (e y) :=
  sorry

/-- Negative resolution of MathOverflow 262745 (Speyer, 2017) and MathOverflow 69397 (Georges,
2011). -/
theorem mathoverflow_262745 :
    ¬ (∀ (p n : ℕ) [Fact p.Prime] (Γ : Type) [Group Γ] [Finite Γ],
        Nat.card Γ = p ^ n →
        ∃ (m : MulPolynomial p n) (inv : InvPolynomial p n),
          IsUnipotentGroupLaw m inv ∧
          ∃ e : Γ ≃ (Fin n → ZMod p), ∀ x y,
            e (x * y) = evalMul (RingHom.id (ZMod p)) m (e x) (e y)) :=
  sorry

end Mathoverflow262745

end
