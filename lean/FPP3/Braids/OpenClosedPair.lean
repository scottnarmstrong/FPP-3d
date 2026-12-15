module

public import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak convergence and comparisons between open and closed tests
-/

public section

open MeasureTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E F : Type*}
    [TopologicalSpace E] [PseudoMetrizableSpace E] [MeasurableSpace E] [OpensMeasurableSpace E]
    [TopologicalSpace F] [PseudoMetrizableSpace F] [MeasurableSpace F] [OpensMeasurableSpace F]
    {A : Set E} {B : Set F} {ε : ℝ}

theorem eventual_closed_bound {V : ℕ → ProbabilityMeasure F} {Q : ProbabilityMeasure F}
    (hV : Tendsto V atTop (𝓝 Q)) (hB : IsClosed B) (hε : 0 < ε) :
    ∀ᶠ n in atTop, (V n : Measure F).real B ≤ (Q : Measure F).real B + ε := by
  let c := (Q : Measure F).real B + ε
  have hc : 0 ≤ c := add_nonneg measureReal_nonneg hε.le
  have hb : (Q : Measure F) B < ENNReal.ofReal c := by
    refine (ENNReal.toReal_lt_toReal (measure_ne_top _ _) ENNReal.ofReal_ne_top).mp ?_
    rw [ENNReal.toReal_ofReal hc]
    exact lt_add_of_pos_right _ hε
  have hv := ProbabilityMeasure.limsup_measure_closed_le_of_tendsto hV hB
  filter_upwards [eventually_lt_of_limsup_lt (hv.trans_lt hb)] with n hn
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hn.le).trans_eq (ENNReal.toReal_ofReal hc)

theorem open_closed_pair_bound {U : ℕ → ProbabilityMeasure E} {P : ProbabilityMeasure E}
    {V : ℕ → ProbabilityMeasure F} {Q : ProbabilityMeasure F}
    (hU : Tendsto U atTop (𝓝 P)) (hV : Tendsto V atTop (𝓝 Q))
    (hA : IsOpen A) (hB : IsClosed B) (hε : 0 ≤ ε)
    (h : ∀ᶠ n in atTop, (U n : Measure E).real A ≤ (V n : Measure F).real B + ε) :
    (P : Measure E).real A ≤ (Q : Measure F).real B + ε := by
  refine le_of_forall_pos_le_add fun δ hδ => ?_
  let c := (Q : Measure F).real B + ε + δ
  have hc : 0 ≤ c := add_nonneg (add_nonneg measureReal_nonneg hε) hδ.le
  have ha : (P : Measure E) A ≤ ENNReal.ofReal c := by
    refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hU hA).trans
      (liminf_le_of_frequently_le (Eventually.frequently ?_))
    filter_upwards [h,eventual_closed_bound hV hB hδ] with n hn hn'
    have hv : (U n : Measure E).real A ≤ c := by unfold c; linarith
    have hu := ENNReal.ofReal_le_ofReal hv
    rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at hu
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top ha).trans_eq (ENNReal.toReal_ofReal hc)

theorem open_closed_prod_bound [SecondCountableTopology E]
    {V : ℕ → ProbabilityMeasure E} {Q : ProbabilityMeasure E} {D : Set (E × E)}
    (hV : Tendsto V atTop (𝓝 Q)) (hA : IsOpen A) (hD : IsClosed D) (hε : 0 ≤ ε)
    (h : ∀ᶠ n in atTop, let R := (V n : Measure E)
      R.real A ≤ (R.prod R).real D + ε) :
    (Q : Measure E).real A ≤ ((Q : Measure E).prod (Q : Measure E)).real D + ε := by
  have hp : Tendsto (fun n => (V n).prod (V n)) atTop (𝓝 (Q.prod Q)) :=
    (ProbabilityMeasure.continuous_prod.tendsto (Q,Q)).comp (hV.prodMk_nhds hV)
  exact open_closed_pair_bound hV hp hA hD hε h

end FPP3
