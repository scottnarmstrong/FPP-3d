module

public import FPP3.Braids.RationalBundle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The continuous translation action on rational-time fields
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
variable {R : ℝ}

def translateStep (s : ℚ) (i : RationalStep) : RationalStep :=
  rationalStep (i.val.1+s) (i.val.2+s) (add_lt_add_left i.property s)

theorem translateStep_start (s : ℚ) (i : RationalStep) :
    stepStart (translateStep s i) = stepStart i + s := by
  simp [stepStart,translateStep,rationalStep]

theorem translateStep_end (s : ℚ) (i : RationalStep) :
    stepEnd (translateStep s i) = stepEnd i + s := by
  simp [stepEnd,translateStep,rationalStep]

noncomputable def translatePair (v : BraidSpace) : C(BraidPair,BraidPair) :=
  ⟨fun p => (p.1+v,p.2+v),
   (continuous_fst.add continuous_const).prodMk (continuous_snd.add continuous_const)⟩

noncomputable def translateRational (s : ℚ) (v : BraidSpace) (X : RationalField) :
    RationalField :=
  fun i => (X (translateStep s i)).comp (translatePair v)

theorem translateRational_continuous (s : ℚ) (v : BraidSpace) :
    Continuous (translateRational s v) :=
  continuous_pi fun i =>
    (ContinuousMap.continuous_precomp (translatePair v)).comp (continuous_apply (translateStep s i))

end FPP3
