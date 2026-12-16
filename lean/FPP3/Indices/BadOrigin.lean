module

public import FPP3.Indices.CountDrops
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An origin with simultaneous forward and backward estimates
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

/-- Allow an additive constant in the desired oscillation bound. -/
def GoodOrigin (F : ℝ → ℝ) (u v C ε x : ℝ) : Prop :=
  ∀ y ∈ Icc u v, |F y - F x| ≤ ε * (|y - x| + 1) + C

variable {S : Finset ℕ} {p : ℕ → ℝ}

open scoped Classical in
theorem bad_origin_count
    (hp : ∀ i j : ℕ, i ≤ j → (j:ℝ) - i ≤ |p j - p i|)
    (hs : ∀ i ∈ S, p i ∈ Icc u v)
    (hε : 0 < ε) (hδ : 0 ≤ δ) (hd : δ ≤ ε) (hC : 0 ≤ C) (huv : u ≤ v)
    (hF : ∀ x y, u ≤ x → x ≤ y → y ≤ v → F y - F x ≤ δ*(y-x)+C)
    (hwhole : -δ*(v-u) ≤ F v - F u) (hcost : C ≤ δ*(v-u)) :
    ε * (S.filter fun i => ¬ GoodOrigin F u v C ε (p i)).card ≤ 6*δ*(v-u) := by
  let G (x) := F x - δ*x
  have hg (x y) (hx : u ≤ x) (hxy : x ≤ y) (hy : y ≤ v) : G y - G x ≤ C := by
    unfold G
    linarith only [hF x y hx hxy hy]
  let R := S.filter fun i => ∃ y, p i ≤ y ∧ y ≤ v ∧
    ε * (y - p i + 1) + C < G (p i) - G y
  let L := S.filter fun i => ∃ y, y ≤ p i ∧ u ≤ y ∧
    ε * (p i - y + 1) + C < G y - G (p i)
  have hr := count_drops (S := R) hp hε hC huv hg
    (fun i hi => ⟨(hs i (Finset.mem_filter.mp hi).1).1,(Finset.mem_filter.mp hi).2⟩)
  have hl := count_reverse_drops (S := L) hp hε hC huv hg
    (fun i hi => ⟨(hs i (Finset.mem_filter.mp hi).1).2,(Finset.mem_filter.mp hi).2⟩)
  have hsub : (S.filter fun i => ¬ GoodOrigin F u v C ε (p i)) ⊆ R ∪ L := by
    intro i hi
    obtain ⟨hi,hbad⟩ := Finset.mem_filter.mp hi
    unfold GoodOrigin at hbad
    push Not at hbad
    obtain ⟨y,hy,hbad⟩ := hbad
    apply Finset.mem_union.mpr
    rcases le_total (p i) y with h | h
    · left
      refine Finset.mem_filter.mpr ⟨hi,y,h,hy.2,?_⟩
      rw [abs_of_nonneg (sub_nonneg.mpr h)] at hbad
      have h₁ := mul_le_mul_of_nonneg_right hd (sub_nonneg.mpr h)
      have h₂ := mul_nonneg hδ (sub_nonneg.mpr h)
      have h₃ := hF _ _ (hs i hi).1 h hy.2
      unfold G
      rcases lt_abs.mp hbad with h' | h' <;> linarith only [h',h₁,h₂,h₃,hε]
    · right
      refine Finset.mem_filter.mpr ⟨hi,y,h,hy.1,?_⟩
      rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr h)] at hbad
      have h₁ := mul_le_mul_of_nonneg_right hd (sub_nonneg.mpr h)
      have h₂ := mul_nonneg hδ (sub_nonneg.mpr h)
      have h₃ := hF _ _ hy.1 h (hs i hi).2
      unfold G
      rcases lt_abs.mp hbad with h' | h' <;> linarith only [h',h₁,h₂,h₃,hε]
  have hcnt := (Finset.card_le_card hsub).trans (Finset.card_union_le R L)
  have hh := Nat.cast_le (α := ℝ) |>.mpr hcnt
  rw [Nat.cast_add] at hh
  unfold G at hr hl
  linarith only [hr,hl,hwhole,hcost,mul_le_mul_of_nonneg_left hh hε.le]

end FPP3
