module

public import FPP3.Braids.BoxEvents
public import FPP3.Braids.HolderCutoff
public import FPP3.Braids.ScaledInterpolation
public import FPP3.Braids.LocalRegular
public import FPP3.Braids.ShortGuideGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Error interpolation in translated units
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
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


theorem boxField_error (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (hu : W^2 = (r:ℝ)*Q) (o : ℚ) (z : BraidSpace) (X : RationalField)
    (hab : a < b) (x y : BraidSpace) :
    |rationalError X a b x y| = |rationalError (boxField hr W Q o z X)
      (localTime r o a) (localTime r o b) (localPoint W z x) (localPoint W z y)| * Q := by
  rw [boxField,stretch_error hr hW hQ hu _ (localTime_strict hr o hab),translated_error]
  change _ = |rationalError X (worldTime r o (localTime r o a))
    (worldTime r o (localTime r o b)) (worldPoint W z (localPoint W z x))
    (worldPoint W z (localPoint W z y)) / Q| * Q
  rw [worldTime_local hr,worldTime_local hr,worldPoint_local hW,worldPoint_local hW,
    abs_div,abs_of_pos hQ,div_mul_cancel₀ _ hQ.ne']

def BoxInterpolation (ν : ProbabilityMeasure RationalField) (ρ : ℝ)
    {r : ℚ} (hr : 0 < r) (o : ℚ) (z : BraidSpace) (C v : ℝ) (X : RationalField) : Prop :=
  let Q := gaugeEnvelope ν ρ r
  RationalInterpolation (boxField hr (√((r:ℝ)*Q)) Q o z X) 0 ρ C v

theorem box_interpolation (hρ : 0 < ρ) (hr' : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ (r : ℚ) (hr : 0 < r), (r:ℝ) ≤ 1 → ∀ o z, ∀ v : ℝ, 0 ≤ v →
        (ν : Measure RationalField).real {X | ¬ BoxInterpolation ν ρ hr o z C v X} ≤
          5000*exp (-v) := by
  obtain ⟨C,hC,h⟩ := uniform_interpolation hρ (by linarith only [hr'])
  refine ⟨C,hC,?_⟩
  intro ν hν r hr hu o z v hv
  let Q := gaugeEnvelope ν ρ r
  have hp := (stretch_preserving ν hr (√((r:ℝ)*Q)) Q).comp (hν.1.1.2.2.2.1 o z)
  have he := hp.measure_preimage_le {X | ¬ RationalInterpolation X 0 ρ C v}
  exact (ENNReal.toReal_mono (measure_ne_top _ _) he).trans
    (h _ (scaled_model hν hr' hr hu) 0 v hv)

theorem localTime_in_step (hr : 0 < r) (ha : o ≤ a) (hb : b ≤ o+r) :
    0 ≤ localTime r o a ∧ localTime r o b ≤ 0+1 := by
  rw [zero_add,localTime,localTime]
  exact ⟨div_nonneg (sub_nonneg.mpr ha) hr.le,(div_le_one hr).mpr (by linarith)⟩

theorem BoxInterpolation.uniform (h : BoxInterpolation ν ρ hr o z C v X)
    (hν : MomentLimit ν) (hρ : ρ ≤ 1/3) (hu : (r:ℝ) ≤ 1)
    (hR : R ≤ (2:ℝ)^m * √((r:ℝ)*gaugeEnvelope ν ρ r)) :
    BandUniform X o (o+r) (closedBall z R)
      (enlargedBudget ρ C v m 0 * gaugeEnvelope ν ρ r) := by
  let Q := gaugeEnvelope ν ρ r
  let W := √((r:ℝ)*Q)
  have h₀ : 0 < (r:ℝ) := by exact_mod_cast hr
  have hQ : 0 < Q := gaugeEnvelope_pos hν hρ h₀ hu
  have hW : 0 < W := Real.sqrt_pos.mpr (mul_pos h₀ hQ)
  intro s t hs hst ht x hx y hy
  rw [boxField_error hr hW hQ (Real.sq_sqrt (mul_pos h₀ hQ).le) o z _ hst]
  obtain ⟨hs',ht'⟩ := localTime_in_step hr hs ht
  have he : localTime r o t - localTime r o s ≤ 1 := by linarith
  refine mul_le_mul_of_nonneg_right
    (h m 0 _ _ hs' (localTime_strict hr o hst) ht' ?_ _ _ ?_ ?_) hQ.le
  · simp only [dyadicSize,pow_zero,inv_one]
    exact_mod_cast he
  · rw [localPoint_norm hW]
    exact (div_le_iff₀ hW).mpr ((mem_closedBall.mp hx).trans hR)
  rw [localPoint_norm hW]
  exact (div_le_iff₀ hW).mpr ((mem_closedBall.mp hy).trans hR)

end FPP3
