module

public import FPP3.Prism.AgeScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dyadic partition of the cells revealed between two prices
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Finset
variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t a b c r h n β : ℝ} {m j k v : ℕ}

noncomputable def driftTop (h r : ℝ) (m : ℕ) : ℝ :=
  if m = 0 then h else r / (2:ℝ)^(m-1)

noncomputable def driftStrip (C : ι → Pt 2) (t n h r : ℝ) (m : ℕ) : Finset ι :=
  ageStrip C t (ageBottom n m r) (driftTop h r m)

theorem ageStrip_sum (C : ι → Pt 2) (t : ℝ) (hab : a ≤ b) (hbc : b ≤ c) (F : ι → ℝ) :
    (∑ i ∈ ageStrip C t b c, F i) + (∑ i ∈ ageStrip C t a b, F i) =
      ∑ i ∈ ageStrip C t a c, F i := by
  classical
  have hd : Disjoint (ageStrip C t b c) (ageStrip C t a b) := Finset.disjoint_left.mpr
    fun _ hi hj => (mem_ageStrip.mp hi).1.not_gt (mem_ageStrip.mp hj).2
  have he : ageStrip C t b c ∪ ageStrip C t a b = ageStrip C t a c := by
    ext i
    rw [Finset.mem_union,mem_ageStrip,mem_ageStrip,mem_ageStrip]
    exact ⟨fun x => x.elim (fun h => ⟨hab.trans h.1,h.2⟩) (fun h => ⟨h.1,h.2.trans_le hbc⟩),
      fun x => (le_or_gt b (t-Pt.lon (C i))).imp (fun h => ⟨h,x.2⟩) (fun h => ⟨x.1,h⟩)⟩
  rw [← sum_union hd,he]

theorem driftTop_bound (hr : 0 ≤ r) (hh : h ≤ 4*r) (m : ℕ) :
    driftTop h r m ≤ 4*(r/(2:ℝ)^m) := by
  cases m with
  | zero => simpa [driftTop] using hh
  | succ m =>
    simp only [driftTop,Nat.succ_ne_zero,ite_false,Nat.succ_sub_one,pow_succ]
    field_simp
    linarith

theorem driftStrip_bounds (hr : 0 ≤ r) (hrh : r ≤ h) (hh : h ≤ 4*r) {i : ι} (hi : i ∈ driftStrip C t n h r m) :
    t - 4*(r/(2:ℝ)^m) ≤ Pt.lon (C i) ∧ t-h < Pt.lon (C i) ∧ Pt.lon (C i) ≤ t+10 := by
  obtain ⟨hl,hu⟩ := mem_ageStrip.mp hi
  have ht := hu.trans_le (driftTop_bound hr hh m)
  have he : -10 ≤ ageBottom n m r := by
    unfold ageBottom
    split
    · exact le_trans (by norm_num : (-10:ℝ) ≤ 0) (by positivity)
    exact le_rfl
  refine ⟨by linarith only [ht],?_,by linarith only [hl,he]⟩
  unfold driftTop at hu
  split at hu
  · linarith only [hu]
  have hj : r/(2:ℝ)^(m-1) ≤ r :=
    div_le_self hr (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2))
  linarith only [hu,hj,hrh]

end FPP3
