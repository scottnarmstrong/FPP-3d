module

public import FPP3.Braids.RationalCompactSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Composition through a bounded crossing ball is a closed condition
-/

public section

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

theorem closed_compactSplit (i i₁ i₂ : RationalStep) (B H : ℝ) :
    IsClosed {X | CompactSplit X i i₁ i₂ B H} := by
  unfold CompactSplit
  refine closed_all fun x => closed_all fun y => closed_all fun _ => closed_all fun _ => ?_
  refine IsClosed.inter ?_ ?_
  · refine closed_all fun z => isClosed_le (continuous_rational_eval i (x,y))
      ((continuous_rational_eval i₁ (x,z)).add (continuous_rational_eval i₂ (z,y)))
  · refine closed_ball_witness H ?_
    have h₁ : Continuous (fun w : RationalField × BraidSpace => w.1 i₁ (x,w.2)) :=
      (continuous_rational_move i₁).comp
        (continuous_fst.prodMk (continuous_const.prodMk continuous_snd))
    have h₂ : Continuous (fun w : RationalField × BraidSpace => w.1 i₂ (w.2,y)) :=
      (continuous_rational_move i₂).comp
        (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
    exact isClosed_eq ((continuous_rational_eval i (x,y)).comp continuous_fst) (h₁.add h₂)

end FPP3
