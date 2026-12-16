module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# Scalar rules for counting changes

The price estimate on all intervals of length at most `m` is written `E m h p C`.
Its error at length `s` is `C * √(H B) / s`. In the subdivision rules the variables
`x`, `y`, `z`, `w` are these square roots for the pieces and their union.
The left prices use the eight slopes of the first table in Relays, Section 4.
-/

@[expose] public section

namespace FPP3

noncomputable def tariffWeight (i : Fin 8) : ℝ :=
  ((i.val : ℝ) + 1)^2 / 8 *
    (1 / (2 * (i.val : ℝ) + 1) - if i.val = 7 then 0 else 1 / (2 * (i.val : ℝ) + 3))

noncomputable def tariffAlpha (θ q β T : ℝ) (i : Fin 8) : ℝ :=
  q * β / θ - q^2 / 4 * (T^2 * (((i.val : ℝ) + 1) / 8)^2)

theorem tariffWeight_pos (i : Fin 8) : 0 < tariffWeight i := by
  fin_cases i <;> norm_num [tariffWeight]

theorem sum_tariffWeight : ∑ i, tariffWeight i = 1 := by
  norm_num [Fin.sum_univ_succ, tariffWeight]

/-- Closure rules for the scalar induction. The parameter `p₀` is the price at which
one available change already gives the estimate. The middle term uses `T = √D`. -/
structure TariffRules (E : ℝ → ℕ → ℝ → ℝ → Prop) (p₀ : ℝ) : Prop where
  small : ∀ {m : ℝ} {h : ℕ} {p C : ℝ},
    0 < m → m ≤ 2 → 0 < h → 0 < p → 2 ≤ C → E m h p C
  unit : ∀ {m p C : ℝ}, 0 < m → 0 < p → p₀ ≤ p → 2 ≤ C → E m 1 p C
  mono : ∀ {m : ℝ} {h : ℕ} {p C p' C' : ℝ},
    E m h p C → p ≤ p' → C ≤ C' → E m h p' C'
  mix : ∀ {m : ℝ} {h : ℕ} {p C p' C' t : ℝ},
    E m h p C → E m h p' C' → 0 ≤ t → t ≤ 1 →
    E m h ((1 - t) * p + t * p') ((1 - t) * C + t * C')
  divide : ∀ {m a r : ℝ} {k h₀ : ℕ} {α θ A R p C : ℝ},
    0 < m → 0 < a → 0 < r → a + r = 1 → 0 < k → 0 < h₀ →
    0 < α → 0 < θ → 0 ≤ A → 0 ≤ R → 0 ≤ C →
    E (m * a) k α A → E (m * r) h₀ θ R → α * θ ≤ p →
    (∀ x z w : ℝ, 0 ≤ x → 0 ≤ z → 0 ≤ w → x^2 + z^2 = w^2 →
      A * x / a + R * z / r ≤ C * w) →
    E m (k + h₀) p C
  three : ∀ {m a j r : ℝ} {k h₀ : ℕ} {θ q β γ T : ℝ} {A : Fin 8 → ℝ}
      {J R₀ R p C : ℝ},
    0 < m → 0 < a → 0 < j → 0 < r → a + j + r = 1 → 0 < k →
    0 < θ → 0 < q → 0 < β → 0 < γ → 0 < T → (∀ i, 0 < tariffAlpha θ q β T i) →
    (∀ i, 0 ≤ A i) → 0 ≤ J → 0 ≤ R₀ → 0 ≤ R → 0 ≤ C →
    ((h₀ = 0 ∧ θ = 1 ∧ R₀ = 0) ∨ (0 < h₀ ∧ E (m * r) h₀ θ R₀)) →
    (∀ i, E (m * a) k (tariffAlpha θ q β T i) (A i)) →
    E (m * j) k γ J → E (m * r) (k + h₀) β R →
    θ * γ + q * β ≤ (1 + q) * p →
    (∀ x y z w : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ z → 0 ≤ w → x^2 + y^2 + z^2 = w^2 →
      (∑ i, tariffWeight i * A i) * x / a + J * y / j / T + (R₀ + q * R) * z / r ≤
        (1 + q) * C * w) →
    E m (k + h₀) p C

end FPP3
