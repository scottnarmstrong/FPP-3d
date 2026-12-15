module

public import FPP3.Braids.RecordSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A countable dense set of directed time pairs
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

abbrev RationalStep := {p : ℚ × ℚ // p.1 < p.2}

abbrev RationalField := RationalStep → BraidSlice

def rationalStep (l m : ℚ) (h : l < m) : RationalStep := ⟨(l,m),h⟩

noncomputable def stepStart (i : RationalStep) : ℝ := i.val.1

noncomputable def stepEnd (i : RationalStep) : ℝ := i.val.2

theorem step_order (i : RationalStep) : stepStart i < stepEnd i := by
  unfold stepStart stepEnd
  exact_mod_cast i.property

theorem step_cast (h : l < m) : stepStart (rationalStep l m h) = (l:ℝ) ∧
    stepEnd (rationalStep l m h) = (m:ℝ) := ⟨rfl,rfl⟩

theorem continuous_rational_eval (i : RationalStep) (p : BraidPair) :
    Continuous (fun X : RationalField => X i p) :=
  (continuous_apply i).eval continuous_const

theorem continuous_rational_move (i : RationalStep) :
    Continuous (fun w : RationalField × BraidPair => w.1 i w.2) :=
  ((continuous_apply i).comp continuous_fst).eval continuous_snd

end FPP3
