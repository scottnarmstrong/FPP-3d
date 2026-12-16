module

public import FPP3.Indices.Extremes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Interpolation between consecutive points of a logarithmic grid
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

variable {F : ℝ → ℝ} {k u v t : ℝ}

theorem bounded_residual (hl : SharpSlope (fun x => -F x) (-u))
    (hu : SharpSlope F v) (ht : 0 < t) (k : ℝ) :
    ∃ T D : ℝ, 0 ≤ D ∧ ∀ x y, T ≤ x → x ≤ y → y ≤ x+t →
      |(F y-k*y)-(F x-k*x)| ≤ D := by
  obtain ⟨R,C,hC,hc⟩ := hu.1 (v+1) (by linarith)
  obtain ⟨S,B,hB,hb⟩ := hl.1 (-u+1) (by linarith)
  refine ⟨max R S,(|v+1-k|+|-u+1+k|)*t+(B+C),by positivity,?_⟩
  intro x y hx hxy hy
  have hw (a : ℝ) : a*(y-x) ≤ |a| * t :=
    mul_le_mul (le_abs_self a) (by linarith only [hy]) (sub_nonneg.mpr hxy) (abs_nonneg _)
  have he (a : ℝ) := mul_nonneg (abs_nonneg a) ht.le
  apply abs_le.mpr
  rw [add_mul]
  constructor
  · linarith only [hw (-u+1+k),he (v+1-k),hb x y ((le_max_right _ _).trans hx) hxy,hC]
  linarith only [hw (v+1-k),he (-u+1+k),hc x y ((le_max_left _ _).trans hx) hxy,hB]

theorem grid_exponent (hl : SharpSlope (fun x => -F x) (-u))
    (hu : SharpSlope F v) (ht : 0 < t)
    (hh : Tendsto (fun j : ℕ => F (j*t)/(j*t)) atTop (𝓝 k)) :
    Tendsto (fun y => F y/y) atTop (𝓝 k) := by
  obtain ⟨T,D,_,hw⟩ := bounded_residual hl hu ht k
  refine Metric.tendsto_nhds.mpr ?_
  intro ε hε
  have hlim : Tendsto (fun j : ℕ => (j:ℝ)*t) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const ht
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    ((Metric.tendsto_nhds.mp hh _ (half_pos hε)).and
      ((hlim.eventually (eventually_ge_atTop T)).and (hlim.eventually (eventually_gt_atTop 0))))
  filter_upwards [eventually_gt_atTop (0:ℝ),eventually_ge_atTop (N*t),
    eventually_gt_atTop (D/(ε/2))] with y hy hn hd
  let j := ⌊y/t⌋₊
  have hj : N ≤ j := Nat.le_floor ((le_div_iff₀ ht).mpr hn)
  have hx : j*t ≤ y := (le_div_iff₀ ht).mp (Nat.floor_le (by positivity))
  have hz : y ≤ j*t+t := by
    have hz' : y/t < (j:ℝ)+1 := Nat.lt_floor_add_one _
    simpa only [add_mul,one_mul] using ((div_lt_iff₀ ht).mp hz').le
  obtain ⟨he,hT,hj'⟩ := hN j hj
  obtain ⟨hl',hu'⟩ := abs_le.mp (hw (j*t) y hT hx hz)
  have hD := (div_lt_iff₀ (half_pos hε)).mp hd
  have hxy := mul_le_mul_of_nonneg_left hx (half_pos hε).le
  rw [Real.dist_eq,abs_lt,lt_sub_iff_add_lt,sub_lt_iff_lt_add,
    lt_div_iff₀ hj',div_lt_iff₀ hj'] at he
  rw [Real.dist_eq,abs_lt,lt_sub_iff_add_lt,sub_lt_iff_lt_add,
    lt_div_iff₀ hy,div_lt_iff₀ hy]
  exact ⟨by linarith only [hl',he.1,hD,hxy],by linarith only [hu',he.2,hD,hxy]⟩

end FPP3
