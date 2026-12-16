module

public import FPP3.Prediction.Cover
public import FPP3.Prediction.Scores
public import FPP3.Slots.CutBudget

/-!
# Collision bound from later score tests

The probability of the first marker conditional on its observed past
is known before each of the later tests it points to. These predictions
can be grouped at the destination and compared by orthogonality.
-/

public section

open MeasureTheory Set Real Filter
open scoped ENNReal

namespace FPP3

variable {τ ζ : Type*} [MeasurableSpace τ] {ν : Measure τ} [IsProbabilityMeasure ν]
    {M : ℕ} [Fintype ζ] [DecidableEq ζ]
    {N : Fin M × ζ → Finset (Fin M × ζ)}
    {A B : Fin M × ζ → Set (Fin M → τ)} {g : ζ → τ → ℝ} {Y : (Fin M → τ) → ℝ}
    {R p D G L : ℝ}

local notation "P" => Measure.pi (fun _ : Fin M => ν)

omit [Fintype ζ] [DecidableEq ζ] in
theorem prediction_mass_past (i k : Fin M × ζ) (hik : i.1 < k.1) (U : Set (Fin M → τ)) :
    PredictionPast k.1 ((blockCut ν i.1).mass U) := by
  intro x y he
  exact (blockCut ν i.1).avg_keeps ((block_keeps ν i.1).mpr
    (fun l hl => he l (hl.trans_lt hik))) _

theorem prediction_group_past (A : Fin M × ζ → Set (Fin M → τ))
    (hl : ∀ i k, k ∈ N i → i.1 < k.1) (k : Fin M × ζ) :
    PredictionPast k.1 (predictionGroup N (fun i => (blockCut ν i.1).mass (A i)) k) := by
  intro x y h
  exact Finset.sum_congr rfl fun i hi =>
    prediction_mass_past i k (hl i k (Finset.mem_filter.mp hi).2) (A i) x y h

/-- Bessel estimate for the fresh-continuation masses of the first markers. -/
theorem prediction_budget (hp : 0 < p) (hR : 0 ≤ R) (hD : 0 ≤ D)
    (hA : ∀ i, MeasurableSet (A i)) (hB : ∀ k, MeasurableSet (B k))
    (hn : ∀ i, ((N i).card : ℝ) ≤ R)
    (hpred : ∀ k, ((Finset.univ.filter (fun i => k ∈ N i)).card : ℝ) ≤ R)
    (hl : ∀ i k, k ∈ N i → i.1 < k.1)
    (hc : ∀ i, ∀ᵐ x ∂P, x ∈ A i → ∃ k ∈ N i, x ∈ B k)
    (hg : ∀ z, Measurable (g z)) (hb : ∀ z t, |g z t| ≤ G)
    (h₀ : ∀ z, (∫ t, g z t ∂ν) = 0)
    (ho : ∀ z z', z ≠ z' → (∫ t, g z t * g z' t ∂ν) = 0)
    (hd : ∀ z, (∫ t, g z t ^ 2 ∂ν) ≤ D)
    (hY : Measurable Y) (hL : ∀ x, |Y x| ≤ L)
    (htest : ∀ (k : Fin M × ζ) (w : (Fin M → τ) → ℝ), Measurable w →
      (∀ x, w x ∈ Icc (0 : ℝ) 1) →
      (∀ x y, (∀ l, l < k.1 → x l = y l) → w x = w y) →
      p * (∫ x in B k, w x ∂P) ≤ ∫ x, Y x * g k.2 (x k.1) * w x ∂P) :
    (∑ i, ∫ x, (blockCut ν i.1).mass (A i) x ^ 2 ∂P) ≤
      R ^ 2 / p ^ 2 * D * (∫ x, Y x ^ 2 ∂P) := by
  let w := fun i : Fin M × ζ => (blockCut ν i.1).mass (A i)
  let W := predictionGroup N w
  have hw (i) : MemLp (w i) 2 P := by
    refine MemLp.of_bound ((blockCut ν i.1).mass_meas (hA i)).aestronglyMeasurable 1 ?_
    refine Eventually.of_forall fun x => ?_
    have h := (blockCut ν i.1).mass_range (hA i) x
    exact (Real.norm_eq_abs _).trans_le ((abs_of_nonneg h.1).trans_le h.2)
  have hy : MemLp Y 2 P := MemLp.of_bound hY.aestronglyMeasurable L
    (Eventually.of_forall fun x => (Real.norm_eq_abs _).trans_le (hL x))
  have htop (k : Fin M × ζ) : MemLp (fun x => g k.2 (x k.1)) ∞ P :=
    prediction_score_top (hg k.2) (hb k.2) k.1
  have ht (k : Fin M × ζ) : MemLp (fun x => g k.2 (x k.1) * W k x) 2 P :=
    (htop k).mul (predictionGroup_memLp N hw k)
  have hW (k : Fin M × ζ) : PredictionPast k.1 (W k) := prediction_group_past A hl k
  refine prediction_bessel hp hD (Finset.sum_nonneg fun _ _ =>
      integral_nonneg fun _ => sq_nonneg _) hy ht (prediction_orthogonal hW ht h₀ ho) ?_ ?_
  · refine (Finset.sum_le_sum (s := Finset.univ) fun i _ =>
      prediction_diagonal hW ht hd i).trans ?_
    rw [← Finset.mul_sum]
    exact mul_le_mul_of_nonneg_left (predictionGroup_sq hw hR hn hpred) hD
  · have hi (i k : Fin M × ζ) : Integrable (fun x => Y x * g k.2 (x k.1) * w i x) P := by
      have hy' : MemLp (fun x => Y x * g k.2 (x k.1)) 2 P := hy.mul (htop k)
      exact prediction_integrable_mul hy' (hw i)
    exact prediction_lower (g := fun k x => g k.2 (x k.1)) hp.le hA hB
      (fun i => (hw i).integrable (by norm_num))
      (fun i => Eventually.of_forall fun x => ((blockCut ν i.1).mass_range (hA i) x).1)
      (fun i => (blockCut ν i.1).mass_sq (hA i)) hc hi
      (fun i k hik => htest k (w i) ((blockCut ν i.1).mass_meas (hA i))
        ((blockCut ν i.1).mass_range (hA i)) (prediction_mass_past i k (hl i k hik) (A i)))

end FPP3
