module

public import FPP3.Braids.TubeReach
public import FPP3.Braids.TubeRoute
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement from the two comparisons through the outer anchors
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

noncomputable def tubeCostBudget (m : ℕ) (b D C₀ Λ : ℝ) : ℝ :=
  tubeRouteBudget m b D C₀ Λ + weightedTubeBudget m C₀ (tubeBoxBudget m b D C₀)

noncomputable def tubeCharge (m : ℕ) (C₀ Λ : ℝ) : ℝ :=
  4*Λ + 1 + m/(2*boxL m C₀)

theorem tubeCostBudget_pos (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D)
    (hC : 1 ≤ C₀) (hΛ : 0 ≤ Λ) : 0 < tubeCostBudget m b D C₀ Λ :=
  add_pos (tubeRouteBudget_pos m hb hD hC hΛ)
    (weightedTubeBudget_pos m hC (tubeBoxBudget_pos m hb hD hC))

theorem tubeCharge_nonneg (m : ℕ) (hC : 1 ≤ C₀) (hΛ : 0 ≤ Λ) : 0 ≤ tubeCharge m C₀ Λ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  unfold tubeCharge
  positivity

theorem tube_cost (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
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
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (tubeCostBudget m b D C₀ Λ * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
        X.passTime ω u z + X.passTime ω z v ≤ X.passTime ω u v + 1 →
        1 / (4 * boxL m C₀) * ‖Pt.tr (g.symm z)‖^2 / n ≤
          U ω + tubeCharge m C₀ Λ * (A*n^χ) := by
  have hn₁ : 1 ≤ n := by linarith only [hn]
  have hc : 1 ≤ C₀ := hC.symm ▸ tubeReach_one ha hb
  have hr₀ := (zero_le_one.trans hn₁).trans hr
  have hq := one_le_mul_of_one_le_of_one_le hA
    (one_le_rpow hn₁ (by linarith only [hχ] : 0 ≤ χ))
  obtain ⟨U,hU,hU',hh⟩ := tube_route hm hA hD hχ hχ' h hn hc hL hb hb' hΛ hw hw' hr hr' g hB hB' hu hv
  obtain ⟨V,hV,hV',hk⟩ := tube_curvature hm hA hD hχ hχ' h hn hc hL hb hb' hWQ hε hW hWn hr₀ hr' g
  have hs := isOs_add hU hV
    (mul_pos (tubeRouteBudget_pos m hb hD hc hΛ) (zero_lt_one.trans_le hq))
    (mul_pos (weightedTubeBudget_pos m hc (tubeBoxBudget_pos m hb hD hc)) (zero_lt_one.trans_le hq))
  rw [← add_mul] at hs
  refine ⟨_,hs,(fun ω => add_nonneg (hU' ω) (hV' ω)),?_⟩
  intro ω u hu' v hv' z hz
  have hzz : ‖g.symm z‖ ≤ C₀*n := by
    rw [hC]
    exact tube_reach hn₁ ha ha' hb hb' hw' hr₀ hr' g ω (hu u hu') (hv v hv') hz
  have hl := hk ω (g.symm z) ((abs_lon_le_norm _).trans hzz) ((norm_tr_le_norm _).trans hzz)
  rw [g.apply_symm_apply] at hl
  have ht := passTime_triangle hb' ω (anchorA g n C₀) u z
  have ht' := passTime_triangle hb' ω z v (anchorB g n r C₀)
  unfold tubeCharge
  rw [add_mul _ ((m:ℝ)/(2*boxL m C₀)),div_mul_eq_mul_div (m:ℝ) (2*boxL m C₀)]
  linarith only [hl,ht,ht',hh ω u hu' v hv',hz,hq]

end FPP3
