module

public import FPP3.Braids.PairDifference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing convergence of product moments from a dense set to the whole Hilbert space
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped ENNReal Topology BoundedContinuousFunction RealInnerProductSpace

namespace FPP3

variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} {Q : Measure E} {p q : Ω → E} {F G : Lp ℝ 2 Q}
variable {P' : ℕ → Measure Ω}
    {A : Type*} {g : A → Lp ℝ 2 Q}

theorem dense_pair_limit (h₁ : ∀ n, MeasurePreserving p (P' n) Q)
    (h₂ : ∀ n, MeasurePreserving q (P' n) Q)
    (hp : MeasurePreserving p P Q) (hq : MeasurePreserving q P Q)
    (hg : DenseRange g)
    (h : ∀ a, Tendsto (fun n => pairMoment (h₁ n) (h₂ n) (g a)) atTop
      (𝓝 (pairMoment hp hq (g a)))) (F : Lp ℝ 2 Q) :
    Tendsto (fun n => pairMoment (h₁ n) (h₂ n) F) atTop (𝓝 (pairMoment hp hq F)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hc : Continuous (fun G => dist F G * (‖F‖ + ‖G‖)) :=
    (continuous_const.dist continuous_id).mul (continuous_const.add continuous_norm)
  have he : 0 < ε/3 := by positivity
  obtain ⟨a,ha⟩ := hg.exists_mem_open
    (s := {G | dist F G * (‖F‖ + ‖G‖) < ε/3})
    (isOpen_lt hc continuous_const) ⟨F,by simpa using he⟩
  have hh (n : ℕ) := (pairMoment_dist (h₁ n) (h₂ n) F (g a)).trans_lt ha
  have hk := (pairMoment_dist hp hq F (g a)).trans_lt ha
  rw [dist_comm] at hk
  filter_upwards [Metric.tendsto_nhds.mp (h a) _ he] with n hn
  refine (dist_triangle4 _ _ _ _).trans_lt ((add_lt_add (add_lt_add (hh n) hn) hk).trans_eq ?_)
  ring

end FPP3
