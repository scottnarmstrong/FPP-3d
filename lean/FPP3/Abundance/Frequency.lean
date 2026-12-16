module

public import FPP3.Marks.Frequent
public import FPP3.Slots.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Many slots with an available mark

Intersect the event of frequent good blocks with the event on which the
grid path is safe. Averaging the resulting count over all paths requires
only a union bound over possible centers in each slot.
-/

public section

open MeasureTheory Set Filter

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M W : ℕ} {R H S : ℝ} {g : SlotGrid}

theorem abundance_average {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F : Set Ω} {U : Fin M → Set Ω}
    (hF : MeasurableSet F) (hp : 1 / 2 ≤ P.real F) (hU : ∀ i, MeasurableSet (U i))
    (hf : ∀ x ∈ F, ∃ s : Finset (Fin M), M ≤ 2 * s.card ∧ ∀ i ∈ s, x ∈ U i) :
    (M : ℝ) / 4 ≤ ∑ i, P.real (U i) := by
  let f (i : Fin M) := (U i).indicator (1 : Ω → ℝ)
  have hi (i) (_ : i ∈ Finset.univ) : Integrable (f i) P :=
    (integrable_const 1).indicator (hU i)
  have hn (i) (x) : 0 ≤ f i x := indicator_nonneg (fun _ _ => zero_le_one) x
  have he (x) : F.indicator (fun _ => (M : ℝ) / 2) x ≤ ∑ i, f i x := by
    by_cases h : x ∈ F
    · obtain ⟨s, hs, hu⟩ := hf x h
      rw [indicator_of_mem h]
      refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ s)
        (fun i _ _ => hn i x))
      have he : ∀ i ∈ s, f i x = 1 := fun i h => indicator_of_mem (hu i h) _
      rw [Finset.sum_congr rfl he, Finset.sum_const, nsmul_eq_mul, mul_one]
      rw [div_le_iff₀' (by norm_num)]
      exact_mod_cast hs
    rw [indicator_of_notMem h]
    exact Finset.sum_nonneg fun i _ => hn i x
  have hh := integral_mono ((integrable_const ((M : ℝ) / 2)).indicator hF)
    (integrable_finsetSum _ hi) he
  rw [integral_indicator_const _ hF, smul_eq_mul, integral_finsetSum _ hi] at hh
  refine le_trans ?_ (hh.trans_eq (Finset.sum_congr rfl fun i _ => integral_indicator_one (hU i)))
  linarith only [mul_le_mul_of_nonneg_right hp (Nat.cast_nonneg (α := ℝ) M)]

variable (A : MarkGrid W R) (ν : Measure RationalField) [IsProbabilityMeasure ν]
local notation "P" => Measure.pi (fun _ : Fin M => ν)

theorem MarkGrid.abundant_events (hW : 128 ≤ W) (hM : 4 ≤ M)
    (he : g.W = (W : ℚ)) (hG : ∀ x ∈ g.grid, dist x 0 ≤ R)
    (E : Fin M → BraidSpace → Set (Fin M → RationalField)) (hE : ∀ i z, MeasurableSet (E i z))
    (Bad : BraidSpace → Set RationalField) (hBad : ∀ z, MeasurableSet (Bad z))
    (hb : ∀ z, ν.real (Bad z) ≤ 1 / (W : ℝ) ^ 50)
    (hs : (P).real {X | ¬SlotSafe X g.grid g.W H S} ≤ 1 / (M : ℝ))
    (hc : ∀ X, SlotSafe X g.grid g.W H S → ∀ i : Fin M, ∀ z₀ : BraidSpace,
      dist (g.win X i.castSucc) z₀ ≤ 2 → X i ∉ Bad z₀ → ∃ z ∈ A.centers, X ∈ E i z) :
    (M : ℝ) / 4 ≤ ∑ i, ∑ z ∈ A.centers, (P).real (E i z) := by
  obtain ⟨F, hF, hp, hf⟩ := A.frequent hW hM hG (fun z => Bad z)
    (fun z => hBad z) (fun z => hb z)
  let D := {X : Fin M → RationalField | SlotSafe X g.grid g.W H S}
  have hd : MeasurableSet D := measurableSet_slotSafe g.W g.grid H S g.width
  have hprob : 1 / 2 ≤ (P).real (F ∩ D) := by
    have hu : (P).real (F \ D) ≤ (P).real Dᶜ := measureReal_mono (fun _ h => h.2)
    have hl : 1 / (M : ℝ) ≤ 1 / 4 :=
      one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast hM)
    have hi := measureReal_sdiff_add_inter (μ := P) (s := F) hd
    linarith only [hp, hi, hu.trans (hs.trans hl)]
  let U (i : Fin M) := ⋃ z ∈ A.centers, E i z
  have hm (i) : MeasurableSet (U i) :=
    MeasurableSet.biUnion A.centers.countable_toSet (fun z _ => hE i z)
  refine (abundance_average (hF.inter hd) hprob hm ?_).trans
    (Finset.sum_le_sum fun i _ => measureReal_biUnion_finset_le A.centers (E i))
  intro X hx
  obtain ⟨s, hsize, hsafe⟩ := hf X hx.1 (g.win X) (he ▸ g.legal X)
  refine ⟨s, hsize, fun i hi => ?_⟩
  obtain ⟨z, hz, hz'⟩ := hsafe i hi
  obtain ⟨y, hy, hx'⟩ := hc X hx.2 i z hz hz'
  exact mem_iUnion₂.mpr ⟨y, hy, hx'⟩

end FPP3
