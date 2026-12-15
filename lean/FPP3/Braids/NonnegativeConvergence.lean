module

public import FPP3.Braids.CapConvergence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence of expectations from a common quadratic allowance
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ε δ K a b : ℝ} {Y Z : Ω → ℝ}
variable {E : Type*} [TopologicalSpace E] [MeasurableSpace E] [BorelSpace E]
variable {ν : Measure E} [IsProbabilityMeasure ν] [IsProbabilityMeasure P]
variable {X : ℕ → Ω → E} {F G : E → ℝ}

theorem nonnegative_convergence (hX : ∀ j, Measurable (X j))
    (hν : TendstoInDistribution X atTop id (fun _ => P) ν)
    (hF : Continuous F) (h₀ : ∀ x, 0 ≤ F x) (hs : ∀ x, F x ^ 2 ≤ G x)
    (hK : ∀ᶠ j in atTop, Integrable (fun ω => G (X j ω)) P ∧
      (∫ ω, G (X j ω) ∂P) ≤ K)
    (hg : Integrable G ν) (hg' : (∫ x, G x ∂ν) ≤ K) :
    Tendsto (fun j => ∫ ω, F (X j ω) ∂P) atTop (𝓝 (∫ x, F x ∂ν)) := by
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨ε,hε,he⟩ := small_allowance K (show 0 < δ/3 by positivity)
  have hc := cap_convergence hν hF h₀ hε
  have ht := integral_cap_error hε hF.measurable h₀ hg hs hg'
  filter_upwards [hK,Metric.tendsto_nhds.mp hc _ (show 0 < δ/3 by positivity)] with j hj hh
  have hl := integral_cap_error hε (hF.measurable.comp (hX j))
    (fun ω => h₀ (X j ω)) hj.1 (fun ω => hs (X j ω)) hj.2
  rw [dist_comm] at ht
  refine lt_of_le_of_lt (dist_triangle4 _ (∫ ω, min (F (X j ω)) (1/ε) ∂P)
    (∫ x, min (F x) (1/ε) ∂ν) _) ?_
  simp only [Function.comp_apply] at hl
  linarith only [hl,hh,ht,he]

end FPP3
