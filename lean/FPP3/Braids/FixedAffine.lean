module

public import FPP3.Braids.AffineWindow
public import FPP3.Braids.ClosePairTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cost of a fixed affine match under independent field laws
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


noncomputable def affineAllowance (a b : ℚ) (B R : ℝ) : ℝ :=
  2*B*(2*R/((b:ℝ)-a)) + ((b:ℝ)-a)*(2*R/((b:ℝ)-a))^2/2

theorem affineAllowance_nonneg (hab : a < b) (hB : 0 ≤ B) (hR : 0 ≤ R) :
    0 ≤ affineAllowance a b B R := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  unfold affineAllowance
  positivity

theorem matched_affine_price (hab : a < b) (hB : 0 ≤ B) (hR : 0 ≤ R)
    (hν : ScaledModel ν ρ)
    (ha : ‖affineTrack p q a‖ ≤ R) (hb : ‖affineTrack p q b‖ ≤ R) (δ D : ℝ) :
    (fieldPairLaw ν).real (matchedHit a b B δ D (affineTrack p q)) ≤
      (fieldPairLaw ν).real
        (closePair a b (B+3*R) (D+affineAllowance a b B R) δ) := by
  have h := affineRational_preserves hν.2.1 hν.2.2.1 (-p) (-q)
  have he := (MeasurePreserving.id (ν : Measure RationalField)).prod h
  refine ENNReal.toReal_mono (measure_ne_top _ _)
    ((measure_mono ?_).trans (he.measure_preimage_le _))
  rintro V ⟨w,w',hw,h₁,h₂⟩
  have hw' := affineTrack_window hab ha hb
  refine ⟨w,w' + affineTrack p q,matched_affine_close hw hw' (by positivity),
    h₁.raise (le_add_of_nonneg_right (affineAllowance_nonneg hab hB hR)),?_⟩
  exact (affine_action hab.le p q h₂).raise (add_le_add le_rfl
    (affinePotential_bound hab hw.2.1 (affineTrack_speed hab ha hb)))

theorem fixed_affine_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (hB : 0 ≤ B) (D : ℝ) (hR : 0 ≤ R) (hM : 0 ≤ M) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), ∀ ν : ProbabilityMeasure RationalField,
      RecordLaw ν ρ → ∀ p q : BraidSpace,
        ‖affineTrack p q a‖ ≤ R → ‖affineTrack p q b‖ ≤ R →
        (fieldPairLaw ν).real (matchedHit a b B δ D (affineTrack p q)) ≤ δ^M := by
  filter_upwards [closePair_tail hρ hr hab (show 0 ≤ B + 3*R by positivity)
    (D+affineAllowance a b B R) hM] with δ h
  intro ν hν p q ha hb
  exact (matched_affine_price hab hB hR (hν.scaled hr) ha hb δ D).trans (h ν hν)

end FPP3
