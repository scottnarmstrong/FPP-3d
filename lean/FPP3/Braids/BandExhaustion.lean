module

public import FPP3.Braids.BandInfo
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exhaustion of observations away from a time slab
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem bandInfo_restriction (ha : a ≤ s) (hb : t ≤ b) :
    Measurable[bandInfo a b] (restrictRational s t) := by
  let : MeasurableSpace RationalField := bandInfo a b
  refine Measurable.of_eval fun i => ?_
  by_cases h : (s:ℝ) ≤ stepStart i ∧ stepEnd i ≤ t
  · simp_rw [restrictRational_eq h.1 h.2]
    exact bandInfo_evaluation ((show (a:ℝ) ≤ s by exact_mod_cast ha).trans h.1)
      (h.2.trans (by exact_mod_cast hb))
  simp_rw [restrictRational_zero h]
  exact measurable_const

theorem bandInfo_mono (ha : a ≤ s) (hb : t ≤ b) :
    bandInfo s t ≤ bandInfo a b :=
  (bandInfo_restriction ha hb).comap_le

@[instance_reducible]
noncomputable def finiteWings (s t : ℚ) (n : ℕ) : MeasurableSpace RationalField :=
  bandInfo (-(n:ℚ)) s ⊔ bandInfo t n

theorem finiteWings_le (s t : ℚ) (n : ℕ) :
    finiteWings s t n ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  sup_le (bandInfo_le _ _) (bandInfo_le _ _)

theorem finiteWings_mono (s t : ℚ) : Monotone (finiteWings s t) := by
  intro m n h
  have he : (m:ℚ) ≤ n := by exact_mod_cast h
  exact sup_le_sup (bandInfo_mono (neg_le_neg he) le_rfl) (bandInfo_mono le_rfl he)

theorem disjoint_band_side (hst : s < t)
    (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (stepStart i) (stepEnd i))) :
    stepEnd i ≤ s ∨ (t:ℝ) ≤ stepStart i := by
  by_contra! h
  have he : max (s:ℝ) (stepStart i) < min (t:ℝ) (stepEnd i) :=
    max_lt (lt_min (by exact_mod_cast hst) h.1) (lt_min h.2 (step_order i))
  obtain ⟨x,hx,hx'⟩ := exists_between he
  exact disjoint_left.mp hd ⟨(max_lt_iff.mp hx).1,(lt_min_iff.mp hx').1⟩
    ⟨(max_lt_iff.mp hx).2,(lt_min_iff.mp hx').2⟩

theorem restInfo_wings (hst : s < t) : restInfo s t ≤ ⨆ n, finiteWings s t n := by
  refine MeasurableSpace.generateFrom_le ?_
  rintro _ ⟨i,hd,A,hA,rfl⟩
  rcases disjoint_band_side hst hd with h | h
  · obtain ⟨n,hn⟩ := exists_nat_ge (-stepStart i)
    refine (le_iSup (finiteWings s t) n) _ ?_
    have he : (↑(-(n:ℚ)):ℝ) ≤ stepStart i := by push_cast; linarith only [hn]
    exact (le_sup_left : bandInfo (-(n:ℚ)) s ≤ finiteWings s t n) _
      (bandInfo_evaluation he h hA)
  obtain ⟨n,hn⟩ := exists_nat_ge (stepEnd i)
  refine (le_iSup (finiteWings s t) n) _ ?_
  exact (le_sup_right : bandInfo t n ≤ finiteWings s t n) _
    (bandInfo_evaluation h (by exact_mod_cast hn : stepEnd i ≤ ((n:ℚ):ℝ)) hA)

end FPP3
