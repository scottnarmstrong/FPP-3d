module

public import FPP3.Braids.BoxSupremum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform exponents for admissible pairs of cubes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}

theorem admissible_boxes (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hL : 3*s ≤ L)
    (hW : 4 * √m * W ≤ s / 128) (hW' : W^2 = s * (A*s^χ))
    (hp : p.IsAdmissible s W 1) :
    IsOs X.P 1 (2 * boxBudget m ρ b (4*(m:ℝ)) * (A*s^χ))
      (fun ω => ⨆ (u : p.first) (v : p.second), |X.passTime ω u v - dist (u : Pt m) v|) := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hχ₀ := hρ.le.trans hχ
  obtain ⟨_,_,hd,hd'⟩ := cubePair_dists hp hs₀ hW
  obtain ⟨hu,hv⟩ := admissible_width hp
  have hp₁ := hp.2.1
  have hp₂ := hp.2.2.2.1
  have hw := admissible_width_sq hs₀ hA₀ hχ₀ hW' hd m
  have hw' : 256*(2*√m*W) ≤ dist p.center₁ p.center₂ := by linarith only [hW,hd]
  obtain ⟨U,hU,_,he⟩ := uniform_small_boxes hm h hb' hA hρ hχ hχ' (hs.trans hd)
    hb (by positivity) hw (by linarith only [hd',hL]) rfl hw'
    (cubePair_isRectBox_first p hp₁) (cubePair_isRectBox_second p hp₂) hu hv
  have hc := boxBudget_pos m hρ hb (by positivity : 0 ≤ 4*(m:ℝ))
  have hd₀ := hs₀.trans_le hd
  refine passTime_box_supremum hb' ⟨_,cubePair_center₁_mem p hp₁⟩
    ⟨_,cubePair_center₂_mem p hp₂⟩ (by positivity)
    (hU.mono_scale zero_le_one (by positivity) ?_) he
  have hh := (rpow_le_rpow hd₀.le
    (by linarith only [hd',hs] : dist p.center₁ p.center₂ ≤ 2*s) hχ₀).trans
    (dilation_power_le hs₀.le (by norm_num) hχ')
  linarith only [mul_le_mul_of_nonneg_left hh (mul_pos hc hA₀).le]

end FPP3
