module

public import FPP3.Braids.RationalTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The kinetic correction on the canonical rational-time field
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

noncomputable def stepSize (i : RationalStep) : ℝ := stepEnd i - stepStart i

noncomputable def rationalCorrection (i : RationalStep) (X : RationalField)
    (v : BraidPair) : ℝ :=
  X i v - kinetic (stepSize i) v.1 v.2

def spatialCells (p q : BraidSpace) (r : ℝ) : Set BraidPair :=
  closedBall p r ×ˢ closedBall q r

theorem stepSize_pos (i : RationalStep) : 0 < stepSize i := sub_pos.mpr (step_order i)

theorem spatialCells_compact (p q : BraidSpace) (r : ℝ) : IsCompact (spatialCells p q r) :=
  (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)

theorem spatialCells_nonempty (p q : BraidSpace) (hr : 0 ≤ r) :
    (spatialCells p q r).Nonempty :=
  ⟨(p,q),mem_closedBall_self hr,mem_closedBall_self hr⟩

theorem rationalCorrection_continuous (i : RationalStep) :
    Continuous (fun w : RationalField × BraidPair => rationalCorrection i w.1 w.2) :=
  (continuous_rational_move i).sub
    (kinetic_continuous continuous_const (continuous_fst.comp continuous_snd)
      (continuous_snd.comp continuous_snd) (fun _ => (stepSize_pos i).ne'))

theorem rationalCorrection_record (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : ℝ) (j : ℕ)
    (ω : WhiteNoiseConfig (Pt 2)) (i : RationalStep) (x y : BraidSpace) :
    rationalCorrection i (recordRational hf hσ hb L M j ω) (x,y) =
      fieldCorrection (recordField f σ L M j ω) (stepStart i) (stepEnd i) x y := rfl

end FPP3
