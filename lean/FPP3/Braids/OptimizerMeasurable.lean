module

public import FPP3.Braids.OptimizerTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel versions of the unique optimizing path
-/

public section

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
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


theorem FreeNear.eqOn (hw : FreeNear X ℓ p τ₀ w) (he : (Icc (0:ℚ) 1).EqOn w w') :
    FreeNear X ℓ p τ₀ w' := by
  obtain ⟨c,hc,h⟩ := hw
  refine ⟨c,actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr zero_le_one)
    (right_mem_Icc.mpr zero_le_one) hc he,?_⟩
  intro z d hd
  simpa only [initialPrice,he (left_mem_Icc.mpr zero_le_one)] using h z d hd

theorem optimizerTest_iff (hX : RegularField X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (hw : FreeNear X ℓ p 0 w)
    (hu : ∀ z, FreeNear X ℓ p 0 z → (Icc (0:ℚ) 1).EqOn w z) (L : Set RationalTrajectory) :
    X ∈ optimizerTest ℓ p L ↔ clipTrajectory 0 1 w ∈ L := by
  constructor
  · rintro ⟨z,_,hz,ha⟩
    rw [clipTrajectory_eq (hu z (freeNear_of_action h hℓ ha))]
    exact hz
  · intro hm
    have hc := clipTrajectory_eqOn 0 1 w
    have ha := (freeNear_iff_action hX.1 h hℓ).mp hw
    exact ⟨_,action_regularTrack hX.2.1 zero_le_one ha,
      (clipTrajectory_eq hc) ▸ hm,(freeNear_iff_action hX.1 h hℓ).mp (hw.eqOn hc)⟩

theorem free_optimizer_measurable (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    ∃ w : RationalField → RationalTrajectory, Measurable w ∧
      ∀ᵐ X ∂(ν : Measure RationalField), FreeNear X ℓ p 0 (w X) := by
  classical
  let W (X : RationalField) := if h : ∃ w, FreeNear X ℓ p 0 w then h.choose else 0
  let Z (X : RationalField) := clipTrajectory 0 1 (W X)
  have hw : ∀ᵐ X ∂(ν : Measure RationalField), FreeNear X ℓ p 0 (W X) := by
    filter_upwards [free_optimizer hν hℓ p] with X hX
    have h : ∃ w, FreeNear X ℓ p 0 w := ⟨_,hX.choose_spec.1⟩
    simpa only [W,dite_eq_left h] using h.choose_spec
  have hn : NullMeasurable Z (ν : Measure RationalField) := by
    change @Measurable (NullMeasurableSpace RationalField
      (ν : Measure RationalField)) RationalTrajectory _ _ Z
    refine measurable_of_isClosed fun L hL => ?_
    change NullMeasurableSet (Z ⁻¹' L) (ν : Measure RationalField)
    refine (optimizerTest_measurable ℓ p hL).nullMeasurableSet.congr ?_
    filter_upwards [hν.regular,hν.unit_envelope,hw,free_unique hν.perturbation hℓ p]
      with X hX he hW hu
    obtain ⟨_,_,h⟩ := he
    exact propext (optimizerTest_iff hX h hℓ hW (fun z => hu _ z hW) L)
  have hm := hn.aemeasurable
  refine ⟨hm.mk Z,hm.measurable_mk,?_⟩
  filter_upwards [hw,hm.ae_eq_mk] with X hW he
  rw [← he]
  exact hW.eqOn (clipTrajectory_eqOn 0 1 _)

end FPP3
