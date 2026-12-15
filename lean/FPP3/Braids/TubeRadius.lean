module

public import FPP3.Braids.TubeCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common exponential bound for the squared transverse radius
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}
variable {B' : Set (Pt m)} {u v z : Pt m}

noncomputable def tubeRadiusBudget (m : ℕ) (b D C₀ Λ : ℝ) : ℝ :=
  (4 * boxL m C₀) * (tubeCostBudget m b D C₀ Λ + (tubeCharge m C₀ Λ + 1)/log 2)

theorem tubeRadiusBudget_pos (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D)
    (hC : 1 ≤ C₀) (hΛ : 0 ≤ Λ) : 0 < tubeRadiusBudget m b D C₀ Λ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hd := tubeCostBudget_pos m hb hD hC hΛ
  have he := tubeCharge_nonneg m hC hΛ
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  unfold tubeRadiusBudget
  positivity

theorem tube_absorb_charge {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {U : Ω → ℝ} (h : IsOs P 1 (θ*q) U)
    (hθ : 0 < θ) (hq : 1 ≤ q) (hκ : 0 ≤ κ) (ha : 0 < a) :
    IsOs P 1 (a * (θ + (κ+1)/log 2) * q) (fun ω => a * (U ω + κ*q)) := by
  have hq₀ := zero_lt_one.trans_le hq
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  have he := isOs_add_const h (mul_pos hθ hq₀) (mul_nonneg hκ hq₀.le)
  rw [mul_assoc, isOs_mul_iff ha]
  refine he.mono_scale zero_le_one (by positivity) ?_
  rw [add_mul _ (_ / log 2),div_mul_eq_mul_div]
  exact add_le_add le_rfl (div_le_div_of_nonneg_right (by linarith only [hq]) hl.le)

theorem tube_radius (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : C₀ = tubeReach a b) (hL : boxL m C₀*n ≤ L)
    (ha : 0 < a) (ha' : ∀ ω y, a ≤ X.ρ ω y)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ)) (hw' : 500*w ≤ n)
    (hr : n ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hB : IsRectBox B (g 0)) (hB' : IsRectBox B' (g (r • e₁)))
    (hu : ∀ u ∈ B, dist u (g 0) ≤ w) (hv : ∀ v ∈ B', dist v (g (r • e₁)) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (tubeRadiusBudget m b D C₀ Λ * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
        X.passTime ω u z + X.passTime ω z v ≤ X.passTime ω u v + 1 →
        ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hc : 1 ≤ C₀ := hC.symm ▸ tubeReach_one ha hb
  have hq := one_le_mul_of_one_le_of_one_le hA
    (one_le_rpow (by linarith only [hn] : 1 ≤ n) (by linarith only [hχ] : 0 ≤ χ))
  have hd := tubeCostBudget_pos m hb hD hc hΛ
  have he := tubeCharge_nonneg m hc hΛ
  have hp := mul_pos (by norm_num : (0:ℝ) < 4)
    (zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hc)))
  obtain ⟨U,hU,hU',hh⟩ := tube_cost hm hA hD hχ hχ' h hn hC hL ha ha' hb hb' hWQ hε hW hWn hΛ hw hw' hr hr' g hB hB' hu hv
  refine ⟨_,tube_absorb_charge hU hd hq he hp,
    (fun ω => mul_nonneg hp.le (add_nonneg (hU' ω) (mul_nonneg he (zero_le_one.trans hq)))),?_⟩
  intro ω u hu' v hv' z hz
  have h₁ := hh ω u hu' v hv' z hz
  rw [div_le_iff₀ hn₀,one_div,inv_mul_le_iff₀ hp] at h₁
  linarith only [h₁]

end FPP3
