module

public import FPP3.Braids.NestedSchedule
public import FPP3.Braids.TuningBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fitting both the large observation ball and the small changed box
-/

public section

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


theorem NestedUnits.ball (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (ht : D*exp (-(4*T)) ≤ 1) : D*W₀ ≤ (2:ℝ)^(guideRank T) * W := by
  have hw := h.widths.1
  have he : D ≤ exp (4*T) := by
    rwa [exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _),one_mul] at ht
  have hl := mul_le_mul_of_nonneg_right he h.2.2.2.2.1.le
  refine hl.trans ?_
  have hs : exp (4*T) * W₀ = exp (10*T) * (exp (-(6*T))*W₀) := by
    rw [← mul_assoc,← exp_add,show 10*T + -(6*T) = 4*T by ring]
  rw [hs]
  exact mul_le_mul (guideRank_bound T) hw (mul_nonneg (exp_pos _).le h.2.2.2.2.1.le)
    (by positivity)

theorem NestedUnits.tube (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hp : 1 ≤ P₀) (hj : (100*P₀+1)*exp (-(T/2)) ≤ J) :
    TubeUnits r W Q P₀ (100*P₀) (J*W₀) := by
  have hh := h.widths.2.1
  obtain ⟨_,_,_,hr,hw₀,_,hw,hq,_,he,_⟩ := h
  have he' : 0 < P₀ := zero_lt_one.trans_le hp
  refine ⟨by exact_mod_cast hr,hw,hq,he,hp,le_rfl,?_⟩
  apply (mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ 100*P₀+1)).trans
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right hj hw₀.le

theorem NestedUnits.motion (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hl : 0 ≤ L₀) (ht : 10*L₀*exp (-(T/10)) ≤ 1) :
    L₀*W₀/(t₀:ℝ)*(10*(r:ℝ)) ≤ W := by
  have hv := mul_le_mul_of_nonneg_left h.widths.2.2 (by positivity : 0 ≤ 10*L₀)
  have he := mul_le_mul_of_nonneg_right ht h.2.2.2.2.2.2.1.le
  rw [one_mul] at he
  rw [show L₀*W₀/(t₀:ℝ)*(10*(r:ℝ)) = 10*L₀*((r:ℝ)/t₀*W₀) by ring]
  exact hv.trans (by rwa [← mul_assoc])

theorem NestedUnits.gap (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hΛ : 0 ≤ Λ) (ht : 90*Λ*exp (-(T/5)) ≤ 4*δ) :
    90*(r:ℝ)*(Λ*Q₀) ≤ 4*Q*(δ*(t₀:ℝ)) := by
  obtain ⟨_,h₀,_,_,_,_,_,hq,_,_,_,_,_,hu⟩ := h
  rw [div_mul_eq_mul_div,div_le_iff₀ h₀] at hu
  linarith only [mul_le_mul_of_nonneg_left hu hΛ,
    mul_le_mul_of_nonneg_right ht (mul_nonneg hq.le h₀.le)]

end FPP3
