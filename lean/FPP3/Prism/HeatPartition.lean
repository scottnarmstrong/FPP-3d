module

public import FPP3.Prism.HeatDecay
public import FPP3.Prism.DriftPartition
public import FPP3.Prism.DriftSupport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Partitioning the smoothed variance into disjoint physical age strips
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t b r n R L u : ℝ} {m j k v : ℕ}
    {J : Finset ι} {Λ : Finset ℕ} {S : Set ι} {F : (ι → ℝ) → ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}

theorem heatSlope_depends (hf : Measurable F) (hd : DependsOn F S)
    {i : ι} (hi : i ∉ S) (u : ℝ) (z : ι → ℝ) :
    heatSlope u F z i = 0 := by
  have he : DependsOn (normalSlice u F z) S := by
    intro x y h
    apply hd (x := mixNormals (√u) (√(1-u)) z x) (y := mixNormals (√u) (√(1-u)) z y)
    intro j hj
    simp [mixNormals,h j hj]
  rw [heatSlope,normalFirst_depends (F := normalSlice u F z) ((measurable_normalSlice hf u).comp
    (measurable_prodMk_left (x := z))) he hi,zero_div]

theorem heatEnergy_partition (hf : Measurable F)
    (hd : DependsOn F (↑(ageStrip C t (-10) b) : Set ι))
    (hr : 0 ≤ r) (hb : r ≤ b)
    (hJ : ∀ m ≤ youngLevel n, ∀ i ∈ driftStrip C t n b r m, i ∈ J → m ∈ Λ) (u : ℝ) (z : ι → ℝ) :
    heatEnergy J u F z ≤ ∑ m ∈ Λ, heatEnergy (driftStrip C t n b r m) u F z := by
  classical
  let G (i : ι) := if i ∈ J then heatSlope u F z i^2 else 0
  have hg (i : ι) (_ : i ∈ Finset.univ) (hi : i ∉ ageStrip C t (-10) b) : G i = 0 := by
    simp [G,heatSlope_depends hf hd hi]
  have he : heatEnergy J u F z = ∑ i ∈ ageStrip C t (-10) b, G i := by
    rw [Finset.sum_subset (Finset.subset_univ _) hg]
    simp [G,heatEnergy]
  rw [he,← driftStrip_partition C t n hr hb]
  let I := Finset.range (youngLevel n+1)
  have hz (m : ℕ) (hm : m ∈ I) (hn : m ∉ I ∩ Λ) :
      (∑ i ∈ driftStrip C t n b r m, G i) = 0 := by
    refine Finset.sum_eq_zero fun i hi => ?_
    have hl := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
    have hh : i ∉ J := fun hij => hn (Finset.mem_inter.mpr ⟨hm,hJ m hl i hi hij⟩)
    simp [G,hh]
  rw [← Finset.sum_subset (show I ∩ Λ ⊆ I from Finset.inter_subset_left) hz]
  refine le_trans ?_ (Finset.sum_le_sum_of_subset_of_nonneg (show I ∩ Λ ⊆ Λ from Finset.inter_subset_right)
    (fun _ _ _ => heatEnergy_nonneg _ _ _ _))
  refine Finset.sum_le_sum fun m _ => ?_
  refine Finset.sum_le_sum fun i _ => ?_
  unfold G
  split
  · exact le_rfl
  · exact sq_nonneg _

theorem heatMoment_partition (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hd : DependsOn F (↑(ageStrip C t (-10) b) : Set ι))
    (hr : 0 ≤ r) (hb : r ≤ b)
    (hJ : ∀ m ≤ youngLevel n, ∀ i ∈ driftStrip C t n b r m, i ∈ J → m ∈ Λ) (h : ℕ) :
    heatMoment J h F ≤ ∑ m ∈ Λ, heatMoment (driftStrip C t n b r m) h F := by
  obtain ⟨hl,hu⟩ := exposureVariance_bounds h
  have ht := sub_nonneg.mpr hu
  have ht' : 1-exposureVariance h < 1 := sub_lt_self _ hl
  have hi (m : ℕ) (_ : m ∈ Λ) := heatEnergy_integrable hL hf ht ht' (driftStrip C t n b r m)
  unfold heatMoment
  rw [← integral_finsetSum _ hi]
  exact integral_mono (heatEnergy_integrable hL hf ht ht' _) (integrable_finsetSum _ hi)
    (heatEnergy_partition (euclideanLipSq_lipschitz hL hf).continuous.measurable hd hr hb hJ _)

end FPP3
