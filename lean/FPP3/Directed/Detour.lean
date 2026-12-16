module

public import FPP3.Directed.NoGain
public import FPP3.Braids.ClosedWitness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A strict gap on a ball in the intermediate plane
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

/-- Extra cost forced by requiring a trip from 0 to 0 to cross the
intermediate plane at a prescribed position. -/
noncomputable def splitLoss (hs : 0 < s) (ht : 0 < t) (X : RealField) (z : BraidSpace) : ℝ :=
  X ⟨((0,0),(s,z)),hs⟩ + X ⟨((s,z),(s+t,0)),lt_add_of_pos_right _ ht⟩ -
    realOrigin (add_pos hs ht) X

theorem splitLoss_zero (hs : 0 < s) (ht : 0 < t) (X : RealField) :
    splitLoss hs ht X 0 =
      realOrigin hs X + pointNoise (lt_add_of_pos_right s ht) 0 0 X -
        realOrigin (add_pos hs ht) X := by
  rw [pointNoise,noiseSheet_apply,realCost_apply X (lt_add_of_pos_right _ ht)]
  simp only [kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero]
  rfl

theorem splitLoss_continuous (hs : 0 < s) (ht : 0 < t) :
    Continuous (fun p : RealField × BraidSpace => splitLoss hs ht p.1 p.2) := by
  have he : Continuous (fun w : RealField × RealChord => w.1 w.2) := continuous_eval
  refine Continuous.sub (Continuous.add (he.comp (continuous_fst.prodMk ?_))
    (he.comp (continuous_fst.prodMk ?_))) ((realOrigin_continuous _).comp continuous_fst)
  · exact (continuous_const.prodMk (continuous_const.prodMk continuous_snd)).subtype_mk _
  · exact ((continuous_const.prodMk continuous_snd).prodMk continuous_const).subtype_mk _

def Detour (hs : 0 < s) (ht : 0 < t) (r : ℝ) : Set RealField :=
  {X | ∀ z, ‖z‖ ≤ r → r < splitLoss hs ht X z}

theorem detour_open (hs : 0 < s) (ht : 0 < t) (r : ℝ) : IsOpen (Detour hs ht r) := by
  have he : Detour hs ht r = {X | ∃ z, ‖z‖ ≤ r ∧ splitLoss hs ht X z ≤ r}ᶜ := by
    ext X
    simp [Detour]
  rw [he]
  exact (closed_ball_witness r (A := fun X z => splitLoss hs ht X z ≤ r)
    (isClosed_le (splitLoss_continuous hs ht) continuous_const)).isOpen_compl

theorem detour_mono (hs : 0 < s) (ht : 0 < t) (hab : a ≤ b) :
    Detour hs ht b ⊆ Detour hs ht a :=
  fun _ h z hz => hab.trans_lt (h z (hz.trans hab))

theorem detour_of_pos (hs : 0 < s) (ht : 0 < t) (h : 0 < splitLoss hs ht X 0) :
    ∃ k : ℕ, X ∈ Detour hs ht (timeMesh k) := by
  obtain ⟨r,hr,h₀⟩ := exists_between h
  have hc : Continuous (splitLoss hs ht X) :=
    (splitLoss_continuous hs ht).comp (continuous_const.prodMk continuous_id)
  obtain ⟨δ,hδ,hh⟩ := Metric.mem_nhds_iff.mp
    ((hc.tendsto 0).eventually (lt_mem_nhds h₀))
  obtain ⟨k,hk⟩ := (timeMesh_tendsto.eventually (gt_mem_nhds (lt_min hr hδ))).exists
  obtain ⟨h₁,h₂⟩ := lt_min_iff.mp hk
  exact ⟨k,fun z hz => h₁.trans (hh (show z ∈ ball (0:BraidSpace) δ by
    rw [mem_ball,dist_zero_right]; exact hz.trans_lt h₂))⟩

end FPP3
