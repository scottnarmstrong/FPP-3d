module

public import FPP3.Prism.StageWeight
public import FPP3.Prism.BoundedSlope
public import FPP3.Prism.RecordVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slope proxy marks viewed at two observation levels
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

noncomputable def bridgeMarks (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) : ℝ :=
  bridgeMark U C A p q (fun w => F w i) w

theorem measurable_bridgeMarks (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hF : Measurable F) :
    Measurable (bridgeMarks U C A p q F) := by
  refine Measurable.of_eval fun i => ?_
  exact measurable_bridgeMark U C A p hq ((measurable_pi_apply i).comp hF)

theorem bridgeMarks_bound (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hF : Measurable F) (hL : 0 ≤ L) (hb : ∀ w i, |F w i| ≤ L) (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    |bridgeMarks U C A p q F w i| ≤ L :=
  bridgeMark_bound U C A p hq ((measurable_pi_apply i).comp hF) hL (fun w => hb w i) w

theorem stageMarks_integrable [IsProbabilityMeasure μ] (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ)
    (hq : UnitLikelihood q) (hF : Measurable F) (hL : 0 ≤ L) (hb : ∀ w i, |F w i| ≤ L) (β : Finset ι) :
    Integrable (fun z => (∑ i ∈ β, (bridgeMarks U C A s q F (stageSwitch U C A p s z).1 i - bridgeMarks U C A p q F z.1 i)^2)) (μ.prod (normalVector ι)) :=
  block_difference_integrable
    ((measurable_bridgeMarks U C A s hq hF).comp (measurable_stageSwitch U C A p s).fst)
    ((measurable_bridgeMarks U C A p hq hF).comp measurable_fst)
    (fun _ i => bridgeMarks_bound U C A s hq hF hL hb _ i)
    (fun _ i => bridgeMarks_bound U C A p hq hF hL hb _ i) β

theorem stageMarks_integral [IsProbabilityMeasure μ] (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p s : ℝ)
    (hq : UnitLikelihood q) (hF : Measurable F) (hL : 0 ≤ L) (hb : ∀ w i, |F w i| ≤ L) (β : Finset ι) :
    (∫ z, stageWeight U C A p s q z * (∑ i ∈ β, (bridgeMarks U C A s q F (stageSwitch U C A p s z).1 i - bridgeMarks U C A p q F z.1 i)^2) ∂(μ.prod (normalVector ι))) =
      (∑ i ∈ β, markIncrement μ U C A p s q (fun w => F w i)) := by
  have hh (i : ι) (_ : i ∈ β) :
      Integrable (fun z => stageWeight U C A p s q z *
        (bridgeMarks U C A s q F (stageSwitch U C A p s z).1 i - bridgeMarks U C A p q F z.1 i)^2) (μ.prod (normalVector ι)) := by
    refine likelihood_mul_integrable (stageWeight_unit U C A p s hq) ?_
    exact coordinate_difference_integrable
      ((measurable_pi_apply i).comp ((measurable_bridgeMarks U C A s hq hF).comp
        (measurable_stageSwitch U C A p s).fst))
      ((measurable_pi_apply i).comp ((measurable_bridgeMarks U C A p hq hF).comp measurable_fst))
      (fun z => bridgeMarks_bound U C A s hq hF hL hb _ i)
      (fun z => bridgeMarks_bound U C A p hq hF hL hb _ i)
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ hh]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [integral_prod _ (hh i hi)]
  rfl

end FPP3
