module

public import FPP3.Directed.OpenLower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Keeping a cost gap on a short interval of cuts
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

variable {η r : ℝ}

/-- The clamp only serves to make a continuous function on the full product.
It is inactive on every cut used in the estimate. -/
noncomputable def interiorTime (η v : ℝ) : ℝ := min (1-η) (max η v)

theorem interiorTime_mem (hη : η ∈ Ioo (0:ℝ) (1/2)) (v : ℝ) :
    interiorTime η v ∈ Ioo (0:ℝ) 1 :=
  ⟨lt_min (by linarith only [hη.2]) (hη.1.trans_le (le_max_left _ _)),
    (min_le_left _ _).trans_lt (sub_lt_self _ hη.1)⟩

theorem interiorTime_eq (hv : v ∈ Icc η (1-η)) : interiorTime η v = v := by
  rw [interiorTime,max_eq_right hv.1,min_eq_right hv.2]

noncomputable def interiorLoss (hη : η ∈ Ioo (0:ℝ) (1/2)) (X : RealField)
    (w : ℝ × BraidSpace) : ℝ :=
  X ⟨((0,0),(interiorTime η w.1,w.2)),(interiorTime_mem hη _).1⟩ +
    X ⟨((interiorTime η w.1,w.2),(1,0)),(interiorTime_mem hη _).2⟩ -
      realOrigin zero_lt_one X

theorem interiorLoss_eq (hη : η ∈ Ioo (0:ℝ) (1/2))
    (hv : v ∈ Icc η (1-η)) (X : RealField) (z : BraidSpace) :
    interiorLoss hη X (v,z) =
      splitLoss (hη.1.trans_le hv.1) (show 0 < 1-v by linarith only [hη.1,hv.2]) X z := by
  simp only [interiorLoss,interiorTime_eq hv,splitLoss,realOrigin,add_sub_cancel]

theorem interiorLoss_continuous (hη : η ∈ Ioo (0:ℝ) (1/2)) :
    Continuous (fun p : RealField × (ℝ × BraidSpace) => interiorLoss hη p.1 p.2) := by
  have he : Continuous (fun w : RealField × RealChord => w.1 w.2) := continuous_eval
  have ht : Continuous (fun p : RealField × (ℝ × BraidSpace) => interiorTime η p.2.1) :=
    continuous_const.min (continuous_const.max continuous_snd.fst)
  refine Continuous.sub (Continuous.add (he.comp (continuous_fst.prodMk ?_))
    (he.comp (continuous_fst.prodMk ?_))) ((realOrigin_continuous _).comp continuous_fst)
  · exact (continuous_const.prodMk (ht.prodMk continuous_snd.snd)).subtype_mk _
  · exact ((ht.prodMk continuous_snd.snd).prodMk continuous_const).subtype_mk _

def CylinderGap (hη : η ∈ Ioo (0:ℝ) (1/2)) (s r : ℝ) : Set RealField :=
  {X | ∀ w ∈ closedBall (s,(0:BraidSpace)) r, r < interiorLoss hη X w}

theorem cylinderGap_open (hη : η ∈ Ioo (0:ℝ) (1/2)) (s r : ℝ) :
    IsOpen (CylinderGap hη s r) := by
  have he : CylinderGap hη s r =
      {X | ∃ w ∈ closedBall (s,(0:BraidSpace)) r, interiorLoss hη X w ≤ r}ᶜ := by
    ext X
    simp [CylinderGap]
  rw [he]
  exact (closed_witness (isCompact_closedBall _ _)
    (A := fun X w => interiorLoss hη X w ≤ r)
      (isClosed_le (interiorLoss_continuous hη) continuous_const)).isOpen_compl

end FPP3
