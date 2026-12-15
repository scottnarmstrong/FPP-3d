module

public import FPP3.Braids.TubePenalty
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The quadratic cost of reaching a point far from the chord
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
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

theorem tube_curvature (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (weightedTubeBudget m C₀ (tubeBoxBudget m b D C₀) * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ ζ : Pt m, |Pt.lon ζ| ≤ C₀*n → ‖Pt.tr ζ‖ ≤ C₀*n →
        1 / (4 * boxL m C₀) * ‖Pt.tr ζ‖ ^ 2 / n ≤
          X.passTime ω (anchorA g n C₀) (g ζ) + X.passTime ω (g ζ) (anchorB g n r C₀) -
            (r + 4*C₀*n) + (U ω + m*(A*n^χ)/(2 * boxL m C₀)) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have ha := zero_lt_one.trans_le hA
  have hu := weighted_tube_penalty hm hA hD hχ hχ' h hn hC hL hb hb' hWQ hε hW hWn hr hr' g
  refine ⟨_,isOs_pos hu,(fun _ => le_max_right _ _),?_⟩
  intro ω ζ hl ht
  have hq : W^2 = n*Q 10 (localAmplitude n (A*n^χ)) n := by
    rw [localAmplitude_eq hn₀,hWQ]
  have hh := penalty_bound X hb' hb ω g hn₀ hW hWn hC hr hr' le_rfl
    (localAmplitude_pos hn₀ (by positivity)).le hq (le_refl 0) hl ht
  simp only [zero_mul,mul_zero,add_zero,localAmplitude_eq hn₀] at hh
  exact hh.trans (add_le_add le_rfl (add_le_add (le_max_left _ _) le_rfl))

end FPP3
