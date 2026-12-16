module

public import FPP3.Slots.CutDensity
public import FPP3.Relay.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding the record budget by unnumbered collisions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable [Fintype ι] [IsProbabilityMeasure P] (r : CutList P N ι)

theorem FreshCut.mass_sq (q : FreshCut P) (hS : MeasurableSet S) :
    (∫ x in S, q.mass S x ∂P) = ∫ x, q.mass S x ^ 2 ∂P := by
  rw [FreshCut.mass, q.set_avg hS (relayBound_one P hS)]
  have he := q.reverse ((q.avg_bound (relayBound_one P hS))) (relayBound_one P hS)
  have hh : q.avg (q.mass S) = q.mass S := by
    funext x
    unfold FreshCut.avg
    simp only [q.mass_splice,integral_const,probReal_univ,one_smul]
  change (∫ x, q.mass S x * q.mass S x ∂P) =
    ∫ x, q.avg (q.mass S) x * S.indicator (fun _ => 1) x ∂P at he
  rw [hh] at he
  simpa only [pow_two,FreshCut.mass] using he.symm

theorem FreshCut.mass_mono (q : FreshCut P) (hU : MeasurableSet U)
    (hV : MeasurableSet V) (hu : U ⊆ V) (x : Ω) : q.mass U x ≤ q.mass V x := by
  rw [FreshCut.mass,FreshCut.mass,q.avg_event hU,q.avg_event hV]
  exact measureReal_mono (preimage_mono hu)

theorem CutList.price_term (h : ∀ j, r.capacity j ≤ H) (hU : MeasurableSet U)
    (j : Fin N) :
    let f := U.indicator (fun _ => (1:ℝ))
    (∫ x, f x * (r.records h).weight j f x ∂P.restrict r.domain) =
      ∑ i, ∫ x in r.cell j i ∩ U, (r.cut i).mass (r.cell j i ∩ U) x ∂P := by
  let f := U.indicator (fun _ => (1:ℝ))
  have hf : RelayBound (P.restrict r.domain) f 1 := relayBound_one _ hU
  have he : (fun x => f x * (r.records h).weight j f x) =ᵐ[P.restrict r.domain]
      U.indicator (r.eval j f) := by
    filter_upwards [r.weight h j hf] with x hx
    rw [← hx]
    by_cases h : x ∈ U <;> simp [f,h]
  dsimp only
  rw [integral_congr_ae he,integral_indicator hU,r.split_integral j hU
    (r.eval_bound hf j).integrable]
  refine Finset.sum_congr rfl fun i _ =>
    setIntegral_congr_fun ((r.cells j i).inter hU) ?_
  intro x hx
  rw [r.eval_at hx.1]
  unfold f FreshCut.mass
  rw [indicator_indicator]

theorem CutList.budget_le (h : ∀ j, r.capacity j ≤ H) (hU : MeasurableSet U)
    (A : ι → Set Ω) (hA : ∀ i, MeasurableSet (A i))
    (he : ∀ j i, r.cell j i ∩ U ⊆ A i) :
    (r.records h).budget 0 N (U.indicator (fun _ => 1)) ≤
      ∑ i, ∫ x, (r.cut i).mass (A i) x ^ 2 ∂P := by
  unfold RelayRecords.budget
  simp only [relayLength_full,one_mul,r.price_term h hU]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun i _ => ?_
  let B (j : Fin N) := r.cell j i ∩ U
  have hm (j : Fin N) : MeasurableSet (B j) := (r.cells j i).inter hU
  have hd : Pairwise (Function.onFun Disjoint B) := by
    intro j k hne
    exact disjoint_left.mpr fun x hx hy =>
      hne (r.ordinal hx.1 hy.1 fun _ => rfl)
  let q := r.cut i
  have hi : Integrable (q.mass (A i)) P := (q.avg_bound (relayBound_one _ (hA i))).integrable
  rw [← FreshCut.mass_sq _ (hA i)]
  refine le_trans ?_ (setIntegral_mono_set hi.integrableOn
    (Eventually.of_forall fun x => (q.mass_range (hA i) x).1)
    (show (⋃ j, B j) ≤ᵐ[P] A i from Eventually.of_forall (fun _ hx =>
      iUnion_subset (fun j => he j i) hx)))
  rw [integral_iUnion_fintype hm hd (fun _ => hi.integrableOn)]
  exact Finset.sum_le_sum fun j _ =>
    integral_mono ((q.avg_bound (relayBound_one P (hm j))).integrable.integrableOn)
      hi.integrableOn (q.mass_mono (hm j) (hA i) (he j i))

end FPP3
