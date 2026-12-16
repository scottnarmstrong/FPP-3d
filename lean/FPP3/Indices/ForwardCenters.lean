module

public import FPP3.Indices.CentralInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A simultaneous inequality for every forward shift

There is a second way to choose the center if only forward shifts matter.
Subtract a slope just below the sharp one, then approach the infimum
on a large interval of increase. This removes the additive allowance.
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

theorem SharpSlope.forward_window (h : SharpSlope F κ) (n : ℕ) :
    ∃ x : ℝ, (n:ℝ) ≤ x ∧ ∀ t : ℝ, 0 ≤ t → t ≤ n →
      κ*t - timeMesh n*(t+1) ≤ F (x+t) - F x := by
  let δ := timeMesh n
  let G (x) := F x - (κ-δ)*x
  have hd : 0 < δ := timeMesh_pos n
  have hd' : δ ≤ 1 := timeMesh_le_one n
  obtain ⟨T,C,hC,hb⟩ := h.1 (κ+1) (by linarith)
  have he (x y) (hx : T ≤ x) (hxy : x ≤ y) : G y - G x ≤ 2*(y-x)+C := by
    unfold G
    linarith only [hb x y hx hxy,mul_le_mul_of_nonneg_right hd' (sub_nonneg.mpr hxy)]
  have hh := h.2 (κ-δ) (by linarith)
  unfold HasUpperSlope at hh
  push Not at hh
  obtain ⟨u,v,hu,huv,hl⟩ := hh (max T (n:ℝ)) (C+2*n+1) (by positivity)
  have ht := (le_max_left _ _).trans hu
  let S := G '' Icc u v
  have hs : S.Nonempty := ⟨G u,u,⟨le_rfl,huv⟩,rfl⟩
  have hbd : BddBelow S := by
    refine ⟨G v - (2*(v-u)+C),?_⟩
    rintro _ ⟨y,hy,rfl⟩
    linarith only [he y v (ht.trans hy.1) hy.2,hy.1]
  obtain ⟨_,⟨x,hx,rfl⟩,hx'⟩ := exists_lt_of_csInf_lt hs (lt_add_of_pos_right (sInf S) hd)
  have hstep : G v - G u > C+2*n+1 := by unfold G; linarith only [hl]
  have hgap : (n:ℝ) ≤ v-x := by
    have hu' := csInf_le hbd (show G u ∈ S from ⟨u,⟨le_rfl,huv⟩,rfl⟩)
    linarith only [hd',hstep,hx',hu',he x v (ht.trans hx.1) hx.2]
  refine ⟨x,((le_max_right _ _).trans hu).trans hx.1,?_⟩
  intro t h₁ h₂
  have hmin := csInf_le hbd (show G (x+t) ∈ S from
    ⟨x+t,⟨hx.1.trans (le_add_of_nonneg_right h₁),by linarith only [hgap,h₂]⟩,rfl⟩)
  have hh : G x < G (x+t) + δ := hx'.trans_le (add_le_add hmin le_rfl)
  unfold G δ at hh
  linarith only [hh]

theorem SharpSlope.forward_centers (h : SharpSlope F κ) :
    ∃ p : ℕ → ℝ, Tendsto p atTop atTop ∧ ∀ t : ℝ, 0 ≤ t →
      ∀ᶠ n in atTop, κ*t - timeMesh n*(t+1) ≤ F (p n+t) - F (p n) := by
  choose p hp hh using h.forward_window
  refine ⟨p,tendsto_atTop_mono hp tendsto_natCast_atTop_atTop,?_⟩
  intro t ht
  filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop t)] with j hj
  exact hh j t ht hj

end FPP3
