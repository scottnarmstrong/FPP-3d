module

public import FPP3.Braids.InnerRecord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Width estimates from the two price comparisons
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


def NestedUnits (T : ℝ) (t₀ r : ℚ) (W₀ Q₀ W Q : ℝ) : Prop :=
  0 ≤ T ∧ 0 < (t₀:ℝ) ∧ (t₀:ℝ) ≤ 1 ∧ 0 < (r:ℝ) ∧ 0 < W₀ ∧ 0 < Q₀ ∧ 0 < W ∧ 0 < Q ∧
  W₀^2 = (t₀:ℝ)*Q₀ ∧ W^2 = (r:ℝ)*Q ∧
  exp (-(6*T)) ≤ (r:ℝ)/(t₀:ℝ) ∧ (r:ℝ)/(t₀:ℝ) ≤ exp (-T) ∧
  Q ≤ exp (-(T/5))*Q₀ ∧ (r:ℝ)/(t₀:ℝ)*Q₀ ≤ exp (-(T/5))*Q

theorem InnerRecord.units (h : InnerRecord ν i j T) (hν : MomentLimit ν) :
    let Q₀ := gaugeEnvelope ν (1/5) (stepSize i)
    let Q := gaugeEnvelope ν (1/10) (stepSize j)
    NestedUnits T (i.val.2-i.val.1) (j.val.2-j.val.1)
      (√(stepSize i*Q₀)) Q₀ (√(stepSize j*Q)) Q := by
  obtain ⟨hi,hj,ht,hu⟩ := h
  have ha := stepSize_pos i
  have hb := stepSize_pos j
  have h₀ := gaugeEnvelope_pos hν (by norm_num : (1:ℝ)/5 ≤ 1/3) ha hi.1
  have h₁ := gaugeEnvelope_pos hν (by norm_num : (1:ℝ)/10 ≤ 1/3) hb hj.1
  simp only [NestedUnits,stepSize_rat]
  exact ⟨ht,ha,hi.1,hb,by positivity,h₀,by positivity,h₁,
    Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity),hu⟩

theorem NestedUnits.widths (h : NestedUnits T t₀ r W₀ Q₀ W Q) :
    exp (-(6*T))*W₀ ≤ W ∧ W ≤ exp (-(T/2))*W₀ ∧
    (r:ℝ)/(t₀:ℝ)*W₀ ≤ exp (-(T/10))*W := by
  obtain ⟨ht,h₀,_,hr,hw₀,hq₀,hw,hq,he₀,he,h₁,h₂,h₃,h₄⟩ := h
  have h₅ := exp_le_one_iff.mpr (by linarith only [ht] : -(T/5) ≤ 0)
  have hl : (r:ℝ)/(t₀:ℝ)*W₀ ≤ exp (-(T/10))*W := by
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow,mul_pow,he₀,he,← Real.exp_nat_mul,show (↑(2:ℕ):ℝ)* -(T/10) = -(T/5) by
      push_cast; ring]
    have hh := mul_le_mul_of_nonneg_left h₄ hr.le
    convert hh using 1 <;> field_simp
  refine ⟨(mul_le_mul_of_nonneg_right h₁ hw₀.le).trans (hl.trans
    (mul_le_of_le_one_left hw.le (exp_le_one_iff.mpr (by linarith only [ht])))),?_,hl⟩
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow,he₀,he,← Real.exp_nat_mul,show (↑(2:ℕ):ℝ)* -(T/2) = -T by push_cast; ring,
    ← mul_assoc]
  exact mul_le_mul ((div_le_iff₀ h₀).mp h₂) (h₃.trans
    (mul_le_of_le_one_left hq₀.le h₅)) hq.le (by positivity)

end FPP3
