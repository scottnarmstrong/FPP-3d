module

public import FPP3.Marks.Routes
public import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Many good blocks on every legal path

Independence gives a product bound for each specified subset of failures.
We sum this over the subsets of at least half the blocks and the finite
family of nearby sequences of marks.
-/

public section

open MeasureTheory Set

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] {ν : Measure Ω} [IsProbabilityMeasure ν]
  {W M : ℕ} {R : ℝ} {G : Finset BraidSpace}

private theorem mark_failure_product (hW : 128 ≤ W) (Bad : ι → Set Ω)
    (hb : ∀ z, ν.real (Bad z) ≤ 1 / (W : ℝ)^50)
    (q : Fin M → ι) (t : Finset (Fin M)) (ht : M ≤ 2 * t.card) :
    (Measure.pi (fun _ : Fin M => ν)).real
      ((t : Set (Fin M)).pi (fun i => Bad (q i))) ≤ (1 / (W : ℝ)^25)^M := by
  have hw : (1 : ℝ) ≤ W := by exact_mod_cast (show 1 ≤ W by omega)
  have he : 1 / (W : ℝ)^50 = (1 / (W : ℝ)^25)^2 := by
    rw [div_pow, one_pow, ← pow_mul]
  have hu : 1 / (W : ℝ)^25 ≤ 1 :=
    div_le_one_of_le₀ (one_le_pow₀ hw) (by positivity)
  rw [Measure.real, Measure.pi_pi_finset, ENNReal.toReal_prod]
  refine (Finset.prod_le_prod₀ (fun _ _ => ENNReal.toReal_nonneg)
    (fun i _ => hb (q i))).trans ?_
  rw [Finset.prod_const, he, ← pow_mul]
  exact pow_le_pow_of_le_one (by positivity) hu ht

private theorem mark_union_cost (hW : 128 ≤ W) (hM : 4 ≤ M) :
    ((W : ℝ)^4)^M * (2^M * (1 / (W : ℝ)^25)^M) ≤ 1 / 4 := by
  have hw : (128 : ℝ) ≤ W := by exact_mod_cast hW
  have hw' : (1 : ℝ) ≤ W := by linarith only [hw]
  have hh : (W : ℝ)^4 * (2 * (1 / (W : ℝ)^25)) ≤ 1 / 4 := by
    have hu := pow_le_pow_right₀ hw' (show 5 ≤ 25 by decide)
    rw [pow_succ' _ 4] at hu
    have hd := mul_le_mul_of_nonneg_right hw (show 0 ≤ (W : ℝ)^4 by positivity)
    rw [← mul_assoc, ← mul_div_assoc, mul_one, div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith only [hd, hu, show 0 ≤ (W : ℝ)^4 by positivity]
  rw [← mul_pow, ← mul_pow]
  exact (pow_le_pow_left₀ (by positivity) hh M).trans
    (pow_le_of_le_one (by norm_num) (by norm_num) (by omega))

private theorem mark_all_routes (hW : 128 ≤ W) (hM : 4 ≤ M)
    (S : Finset (Fin M → ι)) (hS : S.card ≤ (W^4)^M) (Bad : ι → Set Ω)
    (hBad : ∀ z, MeasurableSet (Bad z)) (hb : ∀ z, ν.real (Bad z) ≤ 1 / (W : ℝ)^50) :
    ∃ E : Set (Fin M → Ω), MeasurableSet E ∧
      3 / 4 ≤ (Measure.pi (fun _ : Fin M => ν)).real E ∧
      ∀ X ∈ E, ∀ q ∈ S, ∃ s : Finset (Fin M), M ≤ 2 * s.card ∧
        ∀ i ∈ s, X i ∉ Bad (q i) := by
  classical
  let T := (Finset.univ : Finset (Fin M)).powerset.filter (fun t => M ≤ 2 * t.card)
  let F (q : Fin M → ι) (t : Finset (Fin M)) := (t : Set (Fin M)).pi (fun i => Bad (q i))
  let D := ⋃ q ∈ S, ⋃ t ∈ T, F q t
  have hd : MeasurableSet D := MeasurableSet.biUnion S.countable_toSet (fun q _ =>
    MeasurableSet.biUnion T.countable_toSet (fun t _ =>
      MeasurableSet.pi t.countable_toSet (fun i _ => hBad (q i))))
  have hT : (T.card : ℝ) ≤ 2^M := by
    have he : T.card ≤ 2^M := by
      refine (Finset.card_filter_le _ _).trans ?_
      simp
    exact_mod_cast he
  refine ⟨Dᶜ, hd.compl, ?_, ?_⟩
  · rw [measureReal_compl hd, probReal_univ]
    have hu : (Measure.pi (fun _ : Fin M => ν)).real D ≤ 1 / 4 := by
      refine (measureReal_biUnion_finset_le S (fun q => ⋃ t ∈ T, F q t)).trans ?_
      refine le_trans (b := ∑ _q ∈ S, (2^M * (1 / (W : ℝ)^25)^M)) ?_ ?_
      · refine Finset.sum_le_sum (fun q _ => (measureReal_biUnion_finset_le T (F q)).trans ?_)
        refine (Finset.sum_le_sum (fun t ht =>
          mark_failure_product hW Bad hb q t (Finset.mem_filter.mp ht).2)).trans ?_
        rw [Finset.sum_const, nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right hT (by positivity)
      rw [Finset.sum_const, nsmul_eq_mul]
      exact (mul_le_mul_of_nonneg_right (show (S.card : ℝ) ≤ ((W : ℝ)^4)^M by exact_mod_cast hS)
        (by positivity)).trans (mark_union_cost hW hM)
    linarith only [hu]
  intro X hX q hq
  let B := Finset.univ.filter (fun i => X i ∈ Bad (q i))
  have hs : ¬ M ≤ 2 * B.card := by
    intro he
    have ht : B ∈ T := Finset.mem_filter.mpr
      ⟨Finset.mem_powerset.mpr (Finset.subset_univ _), he⟩
    exact hX (mem_iUnion₂.mpr ⟨q, hq, mem_iUnion₂.mpr
      ⟨B, ht, fun _ hi => (Finset.mem_filter.mp hi).2⟩⟩)
  refine ⟨Bᶜ, ?_, ?_⟩
  · rw [Finset.card_compl, Fintype.card_fin]
    omega
  intro i hi hu
  exact Finset.mem_compl.mp hi (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu⟩)

theorem MarkGrid.frequent (A : MarkGrid W R) (hW : 128 ≤ W) (hM : 4 ≤ M)
    (hG : ∀ x ∈ G, dist x 0 ≤ R) (Bad : ↥A.centers → Set Ω)
    (hBad : ∀ z, MeasurableSet (Bad z)) (hb : ∀ z, ν.real (Bad z) ≤ 1 / (W : ℝ)^50) :
    ∃ E : Set (Fin M → Ω), MeasurableSet E ∧
      3 / 4 ≤ (Measure.pi (fun _ : Fin M => ν)).real E ∧
      ∀ X ∈ E, ∀ p : Fin (M + 1) → BraidSpace, SlotLegal G (W : ℚ) p →
        ∃ s : Finset (Fin M), M ≤ 2 * s.card ∧
          ∀ i ∈ s, ∃ z : ↥A.centers, dist (p i.castSucc) z ≤ 2 ∧ X i ∉ Bad z := by
  obtain ⟨S, hS, hq⟩ := A.routes hW hG M
  obtain ⟨E, hE, hμ, hf⟩ := mark_all_routes hW hM S hS Bad hBad hb
  refine ⟨E, hE, hμ, ?_⟩
  intro X hX p hp
  obtain ⟨q, hq', hd⟩ := hq p hp
  obtain ⟨s, hs, hs'⟩ := hf X hX q hq'
  exact ⟨s, hs, fun i hi => ⟨q i, hd i, hs' i hi⟩⟩

end FPP3
