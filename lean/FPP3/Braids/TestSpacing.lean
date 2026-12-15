module

public import FPP3.Braids.PassStability
public import FPP3.Braids.NestedRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing the spacing after the price and diameter tolerances
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}


def TestSpacing (ν : ProbabilityMeasure RationalField) (L M Λ τ δ : ℝ) (r r' : ℚ) :=
  2*r' ≤ r ∧
  markRadius L M*localWidth ν r'+(localWidth ν r'+localWidth ν r) ≤ 2*localWidth ν r ∧
  2*(5*M*localGauge ν r') ≤ min 1 τ * localGauge ν r ∧
  ∃ T : ℝ, 24*(r':ℝ) ≤ T*(r:ℝ) ∧ T ≤ 1/20 ∧ 2*Λ*√T ≤ δ/2

theorem test_spacing (hν : MomentLimit ν) (hM : 1 ≤ M)
    (L Λ : ℝ) (hτ : 0 < τ₀) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ {r r' : ℚ},
      0 < r → 0 < r' → (r:ℝ) ≤ 1 → (r':ℝ) ≤ η*r → TestSpacing ν L M Λ τ₀ δ r r' := by
  have hm := zero_lt_one.trans_le hM
  have hτ' := lt_min zero_lt_one hτ
  obtain ⟨T,hT,ht,hd⟩ := stability_time Λ hδ
  obtain ⟨η,hη,hh,hs⟩ := scale_ratios hν (lt_min
    (by positivity : 0 < (|markRadius L M|+1)⁻¹)
    (show 0 < min 1 τ₀ / (10*M) by positivity))
  refine ⟨min η (T/24),lt_min hη (by positivity),?_⟩
  intro r r' hr hr' hu hv
  have h : (0:ℝ) < r := by exact_mod_cast hr
  have h' : (0:ℝ) < r' := by exact_mod_cast hr'
  have he := hv.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) h.le)
  have he' := hv.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) h.le)
  have hl := he.trans (mul_le_mul_of_nonneg_right hh h.le)
  have hw := localWidth_pos hν h hu
  have hw' := localWidth_pos hν h' (by linarith only [hu,hl])
  have hg := localGauge_pos hν h hu
  obtain ⟨h₁,h₂⟩ := hs h' h hu he
  refine ⟨by exact_mod_cast (show 2*(r':ℝ) ≤ r by linarith only [hl]),?_,?_,
    T,by linarith only [he'],ht,hd⟩
  · have hi := h₁.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hw.le)
    have ha := (le_inv_mul_iff₀ (by positivity : 0 < |markRadius L M|+1)).mp hi
    linarith only [ha,mul_le_mul_of_nonneg_right (le_abs_self (markRadius L M)) hw'.le]
  have hi := h₂.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) hg.le)
  rw [div_mul_eq_mul_div,le_div_iff₀ (by positivity : 0 < 10*M)] at hi
  linarith only [hi]

end FPP3
