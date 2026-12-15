module

public import FPP3.Braids.RowLog
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent product law of the restricted fields on the row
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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}

noncomputable def slabLaw (ν : ProbabilityMeasure RationalField)
    (τ : ℕ → ℚ) (N : ℕ) (j : Fin N) : Measure RationalField :=
  (ν : Measure RationalField).map (restrictRational (τ j.val) (τ (j.val+1)))

instance slabLaw_probability (ν : ProbabilityMeasure RationalField)
    (τ : ℕ → ℚ) (N : ℕ) (j : Fin N) : IsProbabilityMeasure (slabLaw ν τ N j) :=
  (Measure.isProbabilityMeasure_map_iff
    (restrictRational_continuous (τ j.val) (τ (j.val+1))).measurable.aemeasurable).mpr inferInstance

theorem row_intervals_disjoint (hτ : StrictMono τ) (N : ℕ) :
    Pairwise (Function.onFun Disjoint fun j : Fin N => Ioo (τ j.val:ℝ) (τ (j.val+1):ℝ)) := by
  intro i j hij
  have he (i j : Fin N) (hij : i < j) : (τ (i.val+1):ℝ) ≤ τ j.val := by
    exact_mod_cast hτ.monotone (show i.val+1 ≤ j.val from hij)
  apply disjoint_left.mpr
  intro z hz hz'
  rcases lt_or_gt_of_ne hij with h | h
  · exact hz.2.not_ge ((he i j h).trans hz'.1.le)
  · exact hz'.2.not_ge ((he j i h).trans hz.1.le)

theorem row_law (hi : RationalIndependent ν) (hτ : StrictMono τ) (N : ℕ) :
    MeasurePreserving (timeRows τ N) (ν : Measure RationalField)
      (Measure.pi (slabLaw ν τ N)) := by
  have hh := hi (Fin N) (fun j => (τ j.val:ℝ)) (fun j => (τ (j.val+1):ℝ))
    (row_intervals_disjoint hτ N)
  exact ⟨(timeRows_continuous _ _).measurable,
    hh.map_fun_eq_pi_map (fun _ => (restrictRational_continuous _ _).measurable.aemeasurable)⟩

theorem rowPrice_distribution (h : ScaledModel ν ρ) (hτ : StrictMono τ) (hN : 0 < N) :
    IdentDistrib (fun F : Fin N → RationalField => rowPrice τ F)
      (rationalOrigin (rationalStep _ _ (hτ hN))) (Measure.pi (slabLaw ν τ N))
      (ν : Measure RationalField) := by
  have hm := rowPrice_measurable τ N
  refine ⟨hm.aemeasurable,(rationalOrigin_continuous _).measurable.aemeasurable,?_⟩
  have ht := row_law h.2.2.2.1 hτ N
  rw [← ht.map_eq,Measure.map_map hm ht.measurable]
  exact Measure.map_congr (h.1.mono fun _ hX => rowPrice_timeRows hτ hN hX.1)

theorem rowPrice_memLp (h : ScaledModel ν ρ) (hτ : StrictMono τ) (hN : 0 < N) :
    MemLp (fun F : Fin N → RationalField => rowPrice τ F)
      2 (Measure.pi (slabLaw ν τ N)) :=
  (rowPrice_distribution h hτ hN).memLp_iff.mpr (h.2.2.2.2.2.1.memLp _)

end FPP3
