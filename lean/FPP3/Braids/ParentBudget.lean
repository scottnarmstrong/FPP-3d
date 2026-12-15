module

public import FPP3.Braids.NestedBall
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Writing the adjustment conditions in units of the parent record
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}


def ParentBudget (J L₀ M Λ H D δ η ε : ℝ) : Prop :=
  0 ≤ L₀ ∧ 0 < Λ ∧ 0 ≤ M ∧ M ≤ Λ ∧ H ≤ Λ ∧ 0 ≤ D ∧ D ≤ Λ ∧
  0 < δ ∧ 0 < ε ∧ 100*Λ*δ ≤ J^2 ∧ L₀*δ ≤ J/40 ∧ L₀*δ ≤ η/2

def DepthConditions (T P M₀ α D₄ J L₀ Λ D δ η ε : ℝ) : Prop :=
  10 ≤ T ∧ 1 ≤ P ∧ 0 ≤ M₀ ∧ 40*exp (-T) ≤ α ∧
  D₄*exp (-(4*T)) ≤ 1 ∧ (100*P+1)*exp (-(T/2)) ≤ J ∧
  10*L₀*exp (-(T/10)) ≤ 1 ∧ 90*Λ*exp (-(T/5)) ≤ 4*δ ∧
  10*D*exp (-(T/5)) ≤ α ∧ 5*exp (-(T/2)) ≤ η/2 ∧
  5*M₀*exp (-(T/5)) ≤ ε/2 ∧ 5*M₀*exp (-(T/5)) ≤ Λ ∧
  100*P ≤ (2:ℝ)^(guideRank T)

theorem NestedUnits.tuning (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hp : ParentBudget J L₀ M Λ H D δ η ε)
    (hc : DepthConditions T P₀ M₀ α D₄ J L₀ Λ D δ η ε)
    (hα : BandDuration t₀ a b α) (hs : GuideSchedule a b r k) :
    TuningBudget r W Q (J*W₀) (L₀*W₀/(t₀:ℝ)) (M*Q₀) (Λ*Q₀) (H*Q₀) (D*Q₀)
      (δ*(t₀:ℝ)) (η*W₀) (ε*Q₀) k := by
  obtain ⟨hl,hΛ,hm,hM,hH,hd,hD,hδ,hε,he,h₁,h₂⟩ := hp
  obtain ⟨_,_,_,_,_,_,ht,hg,hu,hw,_⟩ := hc
  have hh := h.motion hl ht
  have hh' := h.gap hΛ.le hg
  have hx := h.saving hα hs hu
  have hy := h.widths.2.1
  obtain ⟨_,h₀,_,_,hw₀,hq₀,_,_,he₀,_⟩ := h
  refine ⟨by positivity,by positivity,by positivity,mul_le_mul_of_nonneg_right hM hq₀.le,
    mul_le_mul_of_nonneg_right hH hq₀.le,by positivity,mul_le_mul_of_nonneg_right hD hq₀.le,
    by positivity,by positivity,?_,hh',hx,?_,?_,hh,?_⟩
  · rw [mul_pow,he₀]
    linarith only [mul_le_mul_of_nonneg_right he (mul_nonneg h₀.le hq₀.le)]
  · rw [div_mul_eq_mul_div,← mul_assoc,mul_div_cancel_right₀ _ h₀.ne']
    linarith only [mul_le_mul_of_nonneg_right h₁ hw₀.le]
  · rw [div_mul_eq_mul_div,← mul_assoc,mul_div_cancel_right₀ _ h₀.ne']
    linarith only [mul_le_mul_of_nonneg_right h₂ hw₀.le]
  linarith only [hy,mul_le_mul_of_nonneg_right hw hw₀.le]

end FPP3
