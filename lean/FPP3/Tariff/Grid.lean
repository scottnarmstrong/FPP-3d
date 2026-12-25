module

public import FPP3.Tariff.Rules
public import Mathlib.Data.Fin.VecNotation

/-!
# Integer tests for a subdivision

Prices, `q`, `β`, `T = √D` and the three lengths have denominator `tariffGrid`.
The integer weights `ρ` need no denominator since a global factor is free.
The ratio `tariffShrink / tariffGrid` is the reciprocal of the factor for doubling
the number of changes.
-/

@[expose] public section

namespace FPP3

abbrev tariffGrid : ℕ := 1000000000
abbrev tariffShrink : ℕ := 1400500

/-- At the last price the interpolation stays at that price. -/
def tariffNext {n : ℕ} (i : Fin n) : Fin n :=
  if h : i.val + 1 < n then ⟨i.val + 1, h⟩ else i

/-- An interpolation address packs the index and the fractional part into one number. -/
def tariffIndex {n : ℕ} (v : Fin (tariffGrid * n)) : Fin n :=
  ⟨v.val / tariffGrid, Nat.div_lt_of_lt_mul v.isLt⟩

/-- Numerator of the interpolated value, with an additional factor of `tariffGrid`. -/
def tariffBlend {n : ℕ} (f : Fin n → ℕ) (v : Fin (tariffGrid * n)) : ℕ :=
  (tariffGrid - (v.val % tariffGrid)) * f (tariffIndex v) +
    v.val % tariffGrid * f (tariffNext (tariffIndex v))

/-- Numerators of the eight weights with common denominator 180180. -/
def tariffWeightNum : Fin 8 → ℕ :=
  ![15015, 12012, 11583, 11440, 11375, 11340, 11319, 96096]

def tariffWeighted (f : Fin 8 → ℕ) : ℕ :=
  Fin.foldr 8 (fun i s => tariffWeightNum i * f i + s) 0

/-- A three-interval choice. The `half` flag selects whether to make half of the
changes on the right before passing mass to the left. -/
structure TariffRow (n : ℕ) where
  half : Bool
  u : Fin n
  g : Fin n
  q : ℕ
  β : ℕ
  T : ℕ
  a : ℕ
  j : ℕ
  r : ℕ
  left : Fin 8 → Fin (tariffGrid * n)
  right : Fin (tariffGrid * n)

variable {n : ℕ}

def TariffRow.theta (w : TariffRow n) (L : Fin n → ℕ) : ℕ :=
  if w.half then L w.u else tariffGrid

def TariffRow.early (w : TariffRow n) : ℕ :=
  if w.half then tariffShrink else tariffGrid

def TariffRow.late (w : TariffRow n) : ℕ :=
  if w.half then tariffShrink else 0

/-- Round up each coefficient after division by the length fraction. -/
def TariffRow.leftCost (w : TariffRow n) (ρ : Fin n → ℕ) : ℕ :=
  w.early * tariffWeighted (fun i => tariffBlend ρ (w.left i)) /
    (180180 * w.a * tariffGrid) + 1

def TariffRow.middleCost (w : TariffRow n) (ρ : Fin n → ℕ) : ℕ :=
  w.early * tariffGrid * ρ w.g / (w.j * w.T) + 1

def TariffRow.rightCost (w : TariffRow n) (ρ : Fin n → ℕ) : ℕ :=
  (w.late * tariffGrid * ρ w.u + w.q * tariffBlend ρ w.right) / (w.r * tariffGrid) + 1

/-- The left interpolation prices may be below the prescribed ones. Multiplying
by the positive denominators gives the inequality with factor `4 * 8^2 = 256`. -/
def TariffRow.check (w : TariffRow n) (L ρ : Fin n → ℕ) (i : Fin n) : Bool :=
  decide (0 < w.q ∧ 0 < w.β ∧ 0 < w.T ∧
    0 < w.a ∧ 0 < w.j ∧ 0 < w.r ∧ w.a + w.j + w.r = tariffGrid ∧
    20 * w.a ≤ 19 * tariffGrid ∧ 20 * w.j ≤ 19 * tariffGrid ∧ 20 * w.r ≤ 19 * tariffGrid ∧
    tariffBlend L w.right ≤ tariffGrid * w.β ∧
    (∀ t, w.theta L * (256 * tariffGrid^2 * tariffBlend L (w.left t) +
      w.q^2 * w.T^2 * (t.val + 1)^2) ≤ 256 * tariffGrid^3 * w.q * w.β) ∧
    w.theta L * L w.g + w.q * w.β ≤ (tariffGrid + w.q) * L i ∧
    ((w.leftCost ρ)^2 + (w.middleCost ρ)^2 + (w.rightCost ρ)^2) * tariffGrid^2 ≤
      ((tariffGrid + w.q) * ρ i)^2)

/-- The last row uses ordinary division with equal lengths at a common price. -/
def tariffCheck (L ρ : Fin n → ℕ) (i : Fin n) : Fin n ⊕ TariffRow n → Bool
  | .inl u => decide (L u ^ 2 ≤ tariffGrid * L i ∧
      8 * (tariffShrink * ρ u)^2 ≤ (tariffGrid * ρ i)^2)
  | .inr w => w.check L ρ i

end FPP3
