module

public import FPP3.Prediction.Budget
public import FPP3.Prediction.Degree
public import FPP3.Slots.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Score control of all retained-row budgets

Use the union over all possible ordinal positions of the first control.
This event works for every thinning. Each occurrence gives a later check
in the same window, with bounded multiplicities in both directions.
-/

public section

open MeasureTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

private theorem prediction_moment_bound {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {f : Ω → ℝ} {a : ℝ} (hf : Measurable f)
    (hb : ∀ x, |f x| ≤ a) : (∫ x, f x ^ 2 ∂μ) ≤ a ^ 2 := by
  have hi : MemLp f 2 μ := MemLp.of_bound hf.aestronglyMeasurable a
    (Eventually.of_forall fun x => (Real.norm_eq_abs _).trans_le (hb x))
  have h := integral_mono hi.integrable_sq (integrable_const (a ^ 2))
    (fun x => sq_le_sq.mpr ((hb x).trans (le_abs_self a)))
  rwa [integral_const, probReal_univ, one_smul] at h

private theorem prediction_budget_power {q v : ℝ} {n : ℕ} (hq : 100 ≤ q)
    (hv : v ≤ (3 * (q * 2 ^ n)) ^ 2) :
    (q ^ 70) ^ 2 / (1 / 2) ^ 2 * q ^ 2 * v ≤ q ^ 200 * 2 ^ (2 * n) := by
  calc
    _ ≤ (q ^ 70) ^ 2 / (1 / 2) ^ 2 * q ^ 2 * (3 * (q * 2 ^ n)) ^ 2 :=
      mul_le_mul_of_nonneg_left hv (by positivity)
    _ = 36 * q ^ 144 * (2 ^ n) ^ 2 := by ring
    _ ≤ q ^ 56 * q ^ 144 * (2 ^ n) ^ 2 := by
      have hh : 36 ≤ q ^ 56 :=
        (show 36 ≤ q by linarith).trans (le_self_pow₀ (by linarith) (by decide))
      gcongr
    _ = q ^ 200 * 2 ^ (2 * n) := by rw [pow_mul' (2 : ℝ) 2 n]; ring

variable {M N : ℕ} {g : SlotGrid} {Z : Finset BraidSpace}
    (r : SlotRow g Z M N) (ν : Measure RationalField) [IsProbabilityMeasure ν]

local notation "P" => Measure.pi (fun _ : Fin M => ν)

/-- A family of centered orthogonal scores testing later marked visits
bounds the counting budget of every increasing subsequence. -/
theorem SlotRow.budget (n Q : ℕ) (hQ : 100 ≤ Q) (hW : (g.W : ℝ) ≤ Q)
    (hbox : ∀ w, (Finset.univ.filter fun i => r.plan.box i = w).card ≤ Q ^ 20)
    (hz : ∀ z (L : ℝ), 1 ≤ L →
      ((Z.filter (fun y => dist z y ≤ L)).card : ℝ) ≤ (10 * L) ^ 2)
    {gscore : ↥Z → RationalField → ℝ} {Y : (Fin M → RationalField) → ℝ}
    (hg : ∀ z, Measurable (gscore z)) (hb : ∀ z t, |gscore z t| ≤ (Q : ℝ))
    (h₀ : ∀ z, (∫ t, gscore z t ∂ν) = 0)
    (ho : ∀ z z', z ≠ z' → (∫ t, gscore z t * gscore z' t ∂ν) = 0)
    (hY : Measurable Y) (hL : ∀ x, |Y x| ≤ 3 * ((Q : ℝ) * 2 ^ n))
    (htest : ∀ (k : Fin M × ↥Z) (w : (Fin M → RationalField) → ℝ), Measurable w →
      (∀ x, w x ∈ Icc (0 : ℝ) 1) →
      (∀ x y, (∀ l, l < k.1 → x l = y l) → w x = w y) →
      1 / 2 * (∫ x in g.center ((Q : ℝ) * 2 ^ n) ∩
        {X | (r.tags.tag k.2).atStep X k.1}, w x ∂P) ≤
          ∫ x, Y x * gscore k.2 (x k.1) * w x ∂P) :
    ∀ {l : ℕ} (e : Fin l → Fin N) (he : StrictMono e) {H : ℝ}
      (hcap : ∀ j, ((r.list ν).thin e he).capacity j ≤ H),
      (((r.list ν).thin e he).records hcap).budget 0 l
        ((r.sourceSet ((Q : ℝ) * 2 ^ n)).indicator (fun _ => 1)) ≤
          (Q : ℝ) ^ 200 * 2 ^ (2 * n) := by
  classical
  let S := (Q : ℝ) * 2 ^ n
  let A (i : Fin M × ↥Z) := r.sourceSet S ∩ ⋃ j, r.cell j i
  let B (k : Fin M × ↥Z) := g.center S ∩ {X | (r.tags.tag k.2).atStep X k.1}
  have hA (i) : MeasurableSet (A i) :=
    (r.source_meas S).inter (MeasurableSet.iUnion fun j => r.cell_meas j i)
  have hB (k) : MeasurableSet (B k) :=
    (g.center_meas S).inter ((r.tags.tag k.2).step_meas k.1)
  have hc (i) : ∀ᵐ X ∂P, X ∈ A i → ∃ k ∈ r.checks Q i, X ∈ B k := by
    refine Eventually.of_forall fun X h => ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp h.2
    obtain ⟨k, hk, hmark⟩ := r.checks_cover hQ hW hbox hj
    exact ⟨k, hk, h.1.1, hmark⟩
  have hn := r.checks_bound hQ hbox hz
  have hb' := prediction_budget (N := r.checks Q) (R := (Q : ℝ) ^ 70)
    (D := (Q : ℝ) ^ 2) (p := 1 / 2) (by norm_num) (by positivity) (by positivity) hA hB
    (fun i => hn i _ fun _ h => .inl h)
    (fun k => hn k _ fun _ h => .inr (Finset.mem_filter.mp h).2)
    (fun _ _ h => (r.mem_checks.mp h).1) hc hg hb h₀ ho
    (fun z => prediction_moment_bound (hg z) (hb z)) hY hL htest
  intro l e he H hcap
  refine (((r.list ν).thin e he).budget_le hcap (r.source_meas S) A hA
    (fun j _ _ h => ⟨h.2, mem_iUnion.mpr ⟨e j, h.1⟩⟩)).trans ?_
  exact hb'.trans (prediction_budget_power (by exact_mod_cast hQ) (prediction_moment_bound hY hL))

end FPP3
