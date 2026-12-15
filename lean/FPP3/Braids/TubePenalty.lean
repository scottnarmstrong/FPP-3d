module

public import FPP3.Braids.TubeBox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A weighted union bound uniform over the transverse labels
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

/-- The imported geometric penalty uses only the value of the scale at n when the
deterministic point allowance vanishes. This coefficient makes that value q. -/
noncomputable def localAmplitude (n q : ℝ) : ℝ := q / n^((1:ℝ)/2 - 1/(10:ℝ))

theorem localAmplitude_pos (hn : 0 < n) (hq : 0 < q) : 0 < localAmplitude n q :=
  div_pos hq (rpow_pos_of_pos hn _)

theorem localAmplitude_eq (hn : 0 < n) (q : ℝ) : Q 10 (localAmplitude n q) n = q := by
  unfold localAmplitude Q
  push_cast
  exact div_mul_cancel₀ _ (rpow_pos_of_pos hn _).ne'

noncomputable def weightedTubeBudget (m : ℕ) (C₀ θ : ℝ) : ℝ :=
  Real.logb 2 (1 + 2 * (((boxCountLon C₀ : ℝ) + 1) *
        (2 / (1 - Real.exp (-(1 / (4 * boxL m C₀ * θ))))) ^ m)) * (2*θ)

theorem weightedTubeBudget_pos (m : ℕ) (hC : 1 ≤ C₀) (hθ : 0 < θ) :
    0 < weightedTubeBudget m C₀ θ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have he : 0 < 1 - exp (-(1 / (4 * boxL m C₀ * θ))) :=
    sub_pos.mpr (exp_lt_one_iff.mpr (neg_lt_zero.mpr (by positivity)))
  exact mul_pos (Real.logb_pos (by norm_num) (lt_add_of_pos_right _ (by positivity)))
    (by positivity)

theorem weighted_tube_penalty (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) :
    IsOs X.P 1 (weightedTubeBudget m C₀ (tubeBoxBudget m b D C₀) * (A*n^χ))
      (boxPenalty X g n r W C₀ 0 10 (localAmplitude n (A*n^χ)) (boxL m C₀)) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have ha := zero_lt_one.trans_le hA
  have hθ := tubeBoxBudget_pos m hb hD hC
  unfold weightedTubeBudget
  rw [mul_assoc,mul_assoc 2]
  exact isOs_boxPenalty X g (localAmplitude_eq hn₀ (A*n^χ)).symm hθ (by positivity) hc
    (fun _ hjk => tube_box hm hA hD hχ hχ' h hn hC hL hb hb' hWQ hε hW hWn hr hr' g hjk _)

end FPP3
