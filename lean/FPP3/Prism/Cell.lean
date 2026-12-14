module

public import FPP3.Prism.Regional
public import IsotropicVariance.Paper.Proofs.Bridge.Pullback
public import IsotropicVariance.Infra.Example.LocalDensity
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Large values of the field on unit cells

The event is quantified over a closed ball. Spatial continuity reduces it
to a countable union, which also localizes it in the noise sigma field.
Its probability is independent of the center and tends to zero with the cutoff.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric Filter
open IsotropicVariance.Infra.WhiteNoiseProps IsotropicVariance.Paper.Proofs.Bridge
open scoped Distributions Topology ENNReal

namespace FPP3

variable {m : ℕ} {f : 𝓓((⊤ : Opens (Pt m)), ℝ)}
  {μ : Measure (WhiteNoiseConfig (Pt m))}

def largeCell (f : 𝓓((⊤ : Opens (Pt m)), ℝ)) (R : ℝ) (x : Pt m) :
    Set (WhiteNoiseConfig (Pt m)) :=
  {ν | ∃ z ∈ closedBall x 2, R < |ν (IsotropicVariance.TestFunction.reflectTranslate f z)|}

theorem largeCell_regional (hs : tsupport ⇑f ⊆ closedBall 0 1) (R : ℝ) (x : Pt m) :
    MeasurableSet[regionInfo (closedBall x 3)] (largeCell f R x) := by
  let X := ↥(closedBall x 2)
  let : Nonempty X := ⟨x, mem_closedBall_self (by norm_num)⟩
  let d := denseSeq X
  let A (z : X) (ν : WhiteNoiseConfig (Pt m)) :=
    |ν (IsotropicVariance.TestFunction.reflectTranslate f z.val)|
  have he : largeCell f R x = ⋃ n, {ν | R < A (d n) ν} := by
    ext ν
    rw [mem_iUnion]
    constructor
    · rintro ⟨z, hz, hh⟩
      have hc : Continuous (fun z : X => A z ν) :=
        ((Infra.Example.continuous_convolution f hs ν).comp continuous_subtype_val).abs
      exact (denseRange_denseSeq X).exists_mem_open (isOpen_lt continuous_const hc)
        ⟨⟨z, hz⟩, hh⟩
    rintro ⟨n, hn⟩
    exact ⟨_, (d n).property, hn⟩
  rw [he]
  refine MeasurableSet.iUnion fun n => ?_
  have hd : dist (d n).val x ≤ 2 := (d n).property
  have ht := (Infra.Example.tsupport_reflectTranslate_subset f hs (d n).val).trans
    (closedBall_subset_closedBall' (by linarith : 1 + dist (d n).val x ≤ 3))
  let : MeasurableSpace (WhiteNoiseConfig (Pt m)) := regionInfo (closedBall x 3)
  have ha : Measurable[regionInfo (closedBall x 3)] (A (d n)) := by
    simpa only [Real.norm_eq_abs] using (regionInfo_eval ht).norm
  exact measurableSet_lt measurable_const ha

theorem largeCell_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1) (R : ℝ) (x : Pt m) :
    MeasurableSet (largeCell f R x) :=
  regionInfo_le (closedBall x 3) _ (largeCell_regional hs R x)

theorem largeCell_stationary (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (R : ℝ) (x : Pt m) :
    μ (largeCell f R x) = μ (largeCell f R 0) := by
  let g := AffineIsometryEquiv.constVAdd ℝ (Pt m) (-x)
  have he (ν : WhiteNoiseConfig (Pt m)) (z : Pt m) :
      whiteAct g ν (IsotropicVariance.TestFunction.reflectTranslate f z) =
        ν (IsotropicVariance.TestFunction.reflectTranslate f (z + x)) := by
    rw [whiteAct_apply]
    congr 1
    ext y
    change f (z - (-x + y)) = f (z + x - y)
    congr 1
    abel
  have hs' : largeCell f R x = whiteAct g ⁻¹' largeCell f R 0 := by
    ext ν
    constructor
    · rintro ⟨z, hz, hv⟩
      refine ⟨z - x, ?_, ?_⟩
      · rwa [mem_closedBall, dist_zero_right, ← dist_eq_norm]
      rw [he, sub_add_cancel]
      exact hv
    rintro ⟨z, hz, hv⟩
    rw [he] at hv
    exact ⟨z + x, by simpa only [mem_closedBall, dist_eq_norm, sub_zero, add_sub_cancel_right] using hz, hv⟩
  have h := rigidMotion_law_eq hμ g (fun ν => isMovedBy_whiteAct g ν)
  rw [Measure.map_id] at h
  rw [hs', ← Measure.map_apply (measurable_whiteAct g) (largeCell_measurable hs R 0), h]

theorem largeCell_tail (hμ : IsWhiteNoise id μ) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    {p : ℝ} (hp : 0 < p) :
    ∃ R : ℝ, 0 ≤ R ∧ ∀ x : Pt m, μ.real (largeCell f R x) ≤ p := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let S := fun n : ℕ => largeCell f (n : ℝ) 0
  have hS (n : ℕ) : MeasurableSet (S n) := largeCell_measurable hs _ _
  have hm : Antitone S := by
    rintro i j hij ν ⟨z, hz, hv⟩
    exact ⟨z, hz, lt_of_le_of_lt (by exact_mod_cast hij) hv⟩
  have he : ⋂ n, S n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun ν hν => ?_
    obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : Pt m) 2).exists_bound_of_continuousOn
      (Infra.Example.continuous_convolution f hs ν).continuousOn
    obtain ⟨n, hn⟩ := exists_nat_gt C
    obtain ⟨z, hz, hv⟩ := mem_iInter.mp hν n
    exact (hn.trans hv).not_ge (by simpa only [Real.norm_eq_abs] using hC z hz)
  have ht := tendsto_measure_iInter_atTop (μ := μ)
    (fun n => (hS n).nullMeasurableSet) hm ⟨0, measure_ne_top _ _⟩
  rw [he, measure_empty] at ht
  have h' := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp ht
  rw [ENNReal.toReal_zero] at h'
  obtain ⟨n, hn⟩ := (h'.eventually (gt_mem_nhds hp)).exists
  refine ⟨n, Nat.cast_nonneg _, fun x => ?_⟩
  rw [measureReal_def, largeCell_stationary hμ hs]
  exact le_of_lt hn

end FPP3
