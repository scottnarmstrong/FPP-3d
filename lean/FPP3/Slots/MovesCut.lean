module

public import FPP3.Slots.Sending
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splicing the same continuation onto a sequence of changes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable {r : CutList P N ι} {h k : ℕ} {x y : Ω}
variable (d₀ : CutMoves r)

theorem CutMoves.walk_later (hj : (j.val : ℝ) < b) (hx : x ∈ r.cell j i)
    (hw : changeWalk (d₀.step b c) h x y) :
    y ∈ r.cell j i ∧ (r.cut i).keeps x y := by
  induction h generalizing y with
  | zero =>
    rw [← show x = y from hw]
    exact ⟨hx,fun _ => rfl⟩
  | succ h ih =>
    obtain ⟨z,hz,k,hk,_,hy⟩ := hw
    obtain ⟨hz',he⟩ := ih hz
    obtain ⟨hy',hu⟩ := d₀.later (show j < k from Nat.cast_lt.mp (hj.trans_le hk)) hy hz'
    exact ⟨hy',fun u => (he u).trans (hu u)⟩

theorem CutMoves.walk_before (hj : b < (j.val : ℝ)+1) (hx : x ∈ r.cell j i)
    (hw : changeWalk (d₀.step a b) h x y) :
    y ∈ r.cell j i ∧ ∀ z, (r.cut i).splice x z ∈ r.cell j i →
      (r.cut i).splice y z ∈ r.cell j i ∧
        changeWalk (d₀.step a b) h ((r.cut i).splice x z) ((r.cut i).splice y z) := by
  induction h generalizing y with
  | zero =>
    rw [← show x = y from hw]
    exact ⟨hx,fun _ hz => ⟨hz,rfl⟩⟩
  | succ h ih =>
    obtain ⟨w,hw,k,hl,hk,hy⟩ := hw
    obtain ⟨hw',he⟩ := ih hw
    have hkj : k < j := Nat.cast_lt.mp (lt_of_add_lt_add_right (hk.trans_lt hj))
    obtain ⟨hy',hu⟩ := d₀.before hkj hy hw'
    refine ⟨hy',fun z hz => ?_⟩
    obtain ⟨h₁,h₂⟩ := he z hz
    obtain ⟨h₃,h₄⟩ := hu z h₁
    exact ⟨h₃,_,h₂,k,hl,hk,h₄⟩

theorem CutMoves.late (hs : d₀.sends b c h U V) (hj : (j.val : ℝ) < b)
    (hS : MeasurableSet[r.past j] S) :
    d₀.sends b c h (U ∩ S) (V ∩ S) := by
  obtain ⟨D,hm,hd,he⟩ := hs
  refine ⟨D,hm,hd,?_⟩
  intro x hx y hy hu hg hw
  obtain ⟨i,hi⟩ := r.cover j x hg
  obtain ⟨hy',ht⟩ := d₀.walk_later hj hi hw
  exact ⟨he x hx y hy hu.1 hg hw,(hS.2 i x hi y hy' ht).mp hu.2⟩

variable [IsProbabilityMeasure P]

theorem CutMoves.lift_one (hj : b < (j.val : ℝ)+1) (hx : x ∈ r.cell j i)
    (hw : changeWalk (d₀.step a b) h x y)
    (hv : MeasurableSet V)
    {D : Set Ω}
    (hD : ∀ u ∈ D, ∀ v ∈ D, 0 < f u → u ∈ r.domain → changeWalk (d₀.step a b) h u v → v ∈ V)
    (h₁ : ∀ᵐ z ∂P, (r.cut i).splice x z ∈ D ∧ (r.cell j i).indicator f ((r.cut i).splice x z) ≤ 1)
    (h₂ : ∀ᵐ z ∂P, (r.cut i).splice y z ∈ D) :
    (r.cut i).avg ((r.cell j i).indicator f) x ≤
    (r.cut i).avg ((r.cell j i).indicator (V.indicator (fun _ => 1))) y := by
  let q := r.cut i
  let F := (r.cell j i).indicator f
  let G := (r.cell j i).indicator (V.indicator (fun _ => (1:ℝ)))
  have hg := ((relayBound_one P hv).indicator (r.cells j i))
  have hg' (z) : 0 ≤ G (q.splice y z) :=
    indicator_nonneg (fun _ _ => indicator_nonneg (fun _ _ => zero_le_one) _) _
  have gi : Integrable (fun z => G (q.splice y z)) P := by
    refine Integrable.of_bound (hg.meas.comp (q.meas y)).aestronglyMeasurable 1 ?_
    refine Eventually.of_forall fun z => ?_
    by_cases h : q.splice y z ∈ r.cell j i <;> by_cases h' : q.splice y z ∈ V <;>
      simp [G,h,h']
  by_cases hi : Integrable (fun z => F (q.splice x z)) P
  · refine integral_mono_ae hi gi ?_
    filter_upwards [h₁,h₂] with z h₁' h₂'
    by_cases h : 0 < F (q.splice x z)
    · obtain ⟨hu,hf'⟩ := (show q.splice x z ∈ r.cell j i ∧ 0 < f (q.splice x z) by
        by_cases h' : q.splice x z ∈ r.cell j i
        · exact ⟨h',by simpa [F,h'] using h⟩
        simp [F,h'] at h)
      obtain ⟨hy,he⟩ := (d₀.walk_before hj hx hw).2 z hu
      have hh := hD _ h₁'.1 _ h₂' hf' (r.sub j i hu) he
      change F (q.splice x z) ≤ G (q.splice y z)
      unfold G
      rw [indicator_of_mem hy,indicator_of_mem hh]
      exact h₁'.2
    exact (le_of_not_gt h).trans (hg' z)
  unfold FreshCut.avg
  rw [integral_undef hi]
  exact integral_nonneg hg'

end FPP3
