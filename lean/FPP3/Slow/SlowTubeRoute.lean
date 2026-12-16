module

public import FPP3.Slow.SlowTubeBox
public import FPP3.Braids.TubeRoute
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cost and curvature of a route through two boxes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}
variable {B' : Set (Pt m)} {u v z : Pt m}

noncomputable def slowTubeRouteBudget (χ : ℝ) (m : ℕ) (b D C₀ Λ : ℝ) : ℝ :=
  2*connectionBudget m χ b Λ * (boxL m C₀*D) + boxBudget m χ b Λ * (boxL m C₀*D)

theorem slow_tubeRouteBudget_pos (hχ : 0 < χ) (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D)
    (hC : 1 ≤ C₀) (hΛ : 0 ≤ Λ) : 0 < slowTubeRouteBudget χ m b D C₀ Λ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hd := zero_lt_one.trans_le hD
  have hρ := hχ
  have he := connectionBudget_pos m hρ hb hΛ
  have hf := boxBudget_pos m hρ hb hΛ
  unfold slowTubeRouteBudget
  positivity

theorem slow_tube_route (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ)) (hw' : 500*w ≤ n)
    (hr : n ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hB : IsRectBox B (g 0)) (hB' : IsRectBox B' (g (r • e₁)))
    (hu : ∀ u ∈ B, dist u (g 0) ≤ w) (hv : ∀ v ∈ B', dist v (g (r • e₁)) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (slowTubeRouteBudget χ m b D C₀ Λ * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        X.passTime ω (anchorA g n C₀) u + X.passTime ω v (anchorB g n r C₀) + X.passTime ω u v ≤
          r + 4*C₀*n + U ω + 4*Λ*(A*n^χ) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hC₀ := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hD₀ := zero_lt_one.trans_le hD
  have ha := zero_lt_one.trans_le hA
  have hρ := hχ
  have he := connectionBudget_pos m hρ hb hΛ
  have hf := boxBudget_pos m hρ hb hΛ
  obtain ⟨U,hU,hU',hh⟩ := slow_tube_outer (r := r) hm hA hD hχ hχ' h hn hC hL hb hb' hΛ hw hw' g hB hB' hu hv
  obtain ⟨V,hV,hV',hk⟩ := slow_tube_inner hm hA hD hχ hχ' h hn hC hL hb hb' hΛ hw hw' hr hr' g hB hB' hu hv
  have hs := isOs_add hU hV (by positivity) (by positivity)
  rw [← add_mul] at hs
  refine ⟨_,hs,(fun ω => add_nonneg (hU' ω) (hV' ω)),?_⟩
  intro ω u hu' v hv'
  linarith only [hh ω u hu' v hv',hk ω u hu' v hv']

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

/-- The imported geometric penalty uses only the value of the scale at n when the
deterministic point allowance vanishes. This coefficient makes that value q. -/

theorem slow_weighted_tube_penalty (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) :
    IsOs X.P 1 (weightedTubeBudget m C₀ (slowTubeBoxBudget χ m b D C₀) * (A*n^χ))
      (boxPenalty X g n r W C₀ 0 10 (localAmplitude n (A*n^χ)) (boxL m C₀)) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have ha := zero_lt_one.trans_le hA
  have hθ := slow_tubeBoxBudget_pos hχ m hb hD hC
  unfold weightedTubeBudget
  rw [mul_assoc,mul_assoc 2]
  exact isOs_boxPenalty X g (localAmplitude_eq hn₀ (A*n^χ)).symm hθ (by positivity) hc
    (fun _ hjk => slow_tube_box hm hA hD hχ hχ' h hn hC hL hb hb' hWQ hε hW hWn hr hr' g hjk _)

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

theorem slow_tube_curvature (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (weightedTubeBudget m C₀ (slowTubeBoxBudget χ m b D C₀) * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ ζ : Pt m, |Pt.lon ζ| ≤ C₀*n → ‖Pt.tr ζ‖ ≤ C₀*n →
        1 / (4 * boxL m C₀) * ‖Pt.tr ζ‖ ^ 2 / n ≤
          X.passTime ω (anchorA g n C₀) (g ζ) + X.passTime ω (g ζ) (anchorB g n r C₀) -
            (r + 4*C₀*n) + (U ω + m*(A*n^χ)/(2 * boxL m C₀)) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have ha := zero_lt_one.trans_le hA
  have hu := slow_weighted_tube_penalty hm hA hD hχ hχ' h hn hC hL hb hb' hWQ hε hW hWn hr hr' g
  refine ⟨_,isOs_pos hu,(fun _ => le_max_right _ _),?_⟩
  intro ω ζ hl ht
  have hq : W^2 = n*Q 10 (localAmplitude n (A*n^χ)) n := by
    rw [localAmplitude_eq hn₀,hWQ]
  have hh := penalty_bound X hb' hb ω g hn₀ hW hWn hC hr hr' le_rfl
    (localAmplitude_pos hn₀ (by positivity)).le hq (le_refl 0) hl ht
  simp only [zero_mul,mul_zero,add_zero,localAmplitude_eq hn₀] at hh
  exact hh.trans (add_le_add le_rfl (add_le_add (le_max_left _ _) le_rfl))

end

end FPP3
