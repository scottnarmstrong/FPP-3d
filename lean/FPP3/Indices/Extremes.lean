module

public import FPP3.Indices.LogProfile
public import FPP3.Indices.SlopeCenters
public import FPP3.Scaling.AxisPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The lower and upper indices select two sequences of centers
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A : ℝ → ℝ} {M c α β : ℝ}

theorem HasUpperSlope.mono (h : HasUpperSlope F a) (hab : a ≤ b) :
    HasUpperSlope F b := by
  obtain ⟨T,C,hC,h⟩ := h
  exact ⟨T,C,hC,fun x y hx hxy => (h x y hx hxy).trans
    (add_le_add_left (mul_le_mul_of_nonneg_right hab (sub_nonneg.mpr hxy)) _)⟩

theorem slope_order (hl : HasUpperSlope (fun x => -F x) (-a))
    (hu : HasUpperSlope F b) : a ≤ b := by
  obtain ⟨T,C,hC,h⟩ := hl
  obtain ⟨R,D,hD,h'⟩ := hu
  by_contra! hbad
  let x := max T R
  let t := (C+D+1) / (a-b)
  have ht : 0 < t := div_pos (by positivity) (sub_pos.mpr hbad)
  have hh : (a-b)*t = C+D+1 := mul_div_cancel₀ _ (sub_pos.mpr hbad).ne'
  linarith only [hh,h x (x+t) (le_max_left _ _) (le_add_of_nonneg_right ht.le),
    h' x (x+t) (le_max_right _ _) (le_add_of_nonneg_right ht.le)]

theorem AxisPowers.sharp (h : AxisPowers A M c α β) (hM : 1 ≤ M) (hc : 0 < c) :
    (α ≤ lowerIndex A ∧ lowerIndex A ≤ upperIndex A ∧ upperIndex A ≤ β) ∧
    SharpSlope (fun x => -logProfile A x) (-lowerIndex A) ∧
    SharpSlope (logProfile A) (upperIndex A) := by
  have ha : α ∈ lowerPowers A :=
    ⟨M,c,hM,hc,fun m n hm hmn => (h m hm n hmn).2.1⟩
  have hb : β ∈ upperPowers A :=
    ⟨M,c⁻¹,hM,inv_pos.mpr hc,fun m n hm hmn => (h m hm n hmn).2.2⟩
  have hA (t : ℝ) (ht : M ≤ t) := h.positive ht
  have hl := fun b => lower_slope_iff (b := b) hM hA
  have hu := fun b => upper_slope_iff (b := b) hM hA
  have hcmp {a b} (ha : a ∈ lowerPowers A) (hb : b ∈ upperPowers A) : a ≤ b :=
    slope_order ((hl a).mp ha) ((hu b).mp hb)
  have hup : BddAbove (lowerPowers A) := ⟨β,fun _ ha => hcmp ha hb⟩
  have hlow : BddBelow (upperPowers A) := ⟨α,fun _ hb => hcmp ha hb⟩
  have hle : lowerIndex A ≤ upperIndex A := le_csInf ⟨β,hb⟩ fun _ h' =>
    csSup_le ⟨α,ha⟩ (fun _ h => hcmp h h')
  have hs : SharpSlope (logProfile A) (upperIndex A) := by
    constructor
    · intro b h'
      obtain ⟨r,hr,hr'⟩ := exists_lt_of_csInf_lt (s := upperPowers A) ⟨β,hb⟩ h'
      exact ((hu r).mp hr).mono hr'.le
    · exact fun b h' h'' => h'.not_ge (csInf_le hlow ((hu b).mpr h''))
  have hs' : SharpSlope (fun x => -logProfile A x) (-lowerIndex A) := by
    constructor
    · intro b h'
      have hneg : -b < lowerIndex A := by linarith only [h']
      obtain ⟨r,hr,hr'⟩ := exists_lt_of_lt_csSup (s := lowerPowers A) ⟨α,ha⟩ hneg
      exact ((hl r).mp hr).mono (by linarith only [hr'])
    intro b h' hh
    have hr : -b ∈ lowerPowers A := (hl _).mpr (by rwa [neg_neg])
    have hn : -b ≤ lowerIndex A := le_csSup hup hr
    linarith only [hn,h']
  exact ⟨⟨le_csSup hup ha,hle,csInf_le hlow hb⟩,hs',hs⟩

/-- An admissible pair of power bounds localizes both indices. Each
extremal slope has a sequence that works at all logarithmic shifts. -/
theorem AxisPowers.extremes (h : AxisPowers A M c α β) (hM : 1 ≤ M) (hc : 0 < c) :
    (α ≤ lowerIndex A ∧ lowerIndex A ≤ upperIndex A ∧ upperIndex A ≤ β) ∧
    (∃ p : ℕ → ℝ, SlopeCenters (logProfile A) (lowerIndex A) p) ∧
    (∃ p : ℕ → ℝ, SlopeCenters (logProfile A) (upperIndex A) p) := by
  obtain ⟨hpos,hl,hu⟩ := h.sharp hM hc
  obtain ⟨p,hp⟩ := hl.centers
  exact ⟨hpos,⟨p,hp.neg⟩,hu.centers⟩

end FPP3
