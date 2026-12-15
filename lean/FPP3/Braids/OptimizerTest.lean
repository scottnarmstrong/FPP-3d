module

public import FPP3.Braids.FreeOptimizer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact tests for the full selected trajectory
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
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


noncomputable def clipTrajectory (a b : ℚ) (w : RationalTrajectory) :=
  (Icc a b).indicator w

theorem clipTrajectory_continuous (a b : ℚ) : Continuous (clipTrajectory a b) := by
  refine continuous_pi fun i => ?_
  by_cases hi : i ∈ Icc a b
  · simpa only [clipTrajectory,indicator_of_mem hi] using
      (continuous_apply i : Continuous fun w : RationalTrajectory => w i)
  · simp only [clipTrajectory,indicator_of_notMem hi]
    exact continuous_const

theorem clipTrajectory_eqOn (a b : ℚ) (w : RationalTrajectory) :
    (Icc a b).EqOn w (clipTrajectory a b w) :=
  fun _ hi => (indicator_of_mem hi w).symm

theorem clipTrajectory_eq (h : (Icc a b).EqOn w w') :
    clipTrajectory a b w = clipTrajectory a b w' := by
  funext i
  by_cases hi : i ∈ Icc a b
  · simp only [clipTrajectory,indicator_of_mem hi,h hi]
  · simp only [clipTrajectory,indicator_of_notMem hi]

def optimizerTest (ℓ : ℝ) (p : BraidSpace) (L : Set RationalTrajectory) : Set RationalField :=
  {X | ∃ w, RegularTrack 0 1 w ∧ clipTrajectory 0 1 w ∈ L ∧
    ActionLe X w (Icc 0 1) 0 1 (freeMinimum X ℓ p + 0 - initialPrice ℓ p w)}

theorem optimizerTest_measurable (ℓ : ℝ) (p : BraidSpace) {L : Set RationalTrajectory}
    (hL : IsClosed L) : MeasurableSet (optimizerTest ℓ p L) := by
  let S (n : ℕ) := pathWindow (Icc 0 1) univ n n ∩ (clipTrajectory 0 1 ⁻¹' L)
  let A (t : RationalField × ℝ) (w : RationalTrajectory) :=
    ActionLe t.1 w (Icc 0 1) 0 1 (t.2 + 0 - initialPrice ℓ p w)
  have hc : IsClosed {z : (RationalField × ℝ) × RationalTrajectory | A z.1 z.2} := by
    refine (actionLe_epigraph_closed (Icc 0 1) 0 1).preimage
      (f := fun z : (RationalField × ℝ) × RationalTrajectory =>
        ((z.1.1,z.2),z.1.2 + 0 - initialPrice ℓ p z.2)) ?_
    exact ((continuous_fst.comp continuous_fst).prodMk continuous_snd).prodMk
      (((continuous_snd.comp continuous_fst).add continuous_const).sub
        ((initialPrice_continuous ℓ p).comp continuous_snd))
  have he : optimizerTest ℓ p L = ⋃ n : ℕ, (fun X => (X,freeMinimum X ℓ p)) ⁻¹'
      {t | ∃ w ∈ S n, A t w} := by
    ext X
    simp only [mem_iUnion,mem_preimage,mem_ofPred_eq,optimizerTest]
    constructor
    · rintro ⟨w,hr,hl,ha⟩
      obtain ⟨n,hn⟩ := hr.window
      exact ⟨n,w,⟨hn,hl⟩,ha⟩
    · rintro ⟨n,w,⟨hn,hl⟩,ha⟩
      exact ⟨w,⟨n,n,hn⟩,hl,ha⟩
  rw [he]
  refine MeasurableSet.iUnion fun n =>
    (measurable_id.prodMk (freeMinimum_measurable ℓ p)) ?_
  exact (closed_witness (A := A) ((pathWindow_compact isClosed_univ _ _ _).inter_right
    (hL.preimage (clipTrajectory_continuous 0 1))) hc).measurableSet

end FPP3
