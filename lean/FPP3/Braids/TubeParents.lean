module

public import FPP3.Braids.TubeTree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Point costs connecting each box to the two outer anchors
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

theorem tube_point (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (p q : Pt m) (hd : n ≤ dist p q ∧ dist p q ≤ boxL m C₀*n) :
    IsOs X.P 1 ((boxL m C₀ * D) * (A*n^χ))
      (fun ω => |X.passTime ω p q - dist p q|) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have ha := zero_lt_one.trans_le (one_le_mul_of_one_le_of_one_le hD hA)
  have hc := one_le_boxL (m := m) (zero_le_one.trans hC)
  have hχ₀ : 0 ≤ χ := by linarith only [hχ]
  have hB := profileScale_pair_le hm ha hχ₀ h
    (p := p) (q := q) ⟨le_trans (by linarith only [hn]) hd.1,hd.2.trans hL⟩ hd.2
  have hc₀ := zero_lt_one.trans_le hc
  refine hB.mono_scale zero_le_one (mul_pos ha (by positivity)) ?_
  linarith only [mul_le_mul_of_nonneg_left (dilation_power_le hn₀.le hc hχ') ha.le]

theorem tube_parents (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (hjk : jk ∈ boxIndex m n W C₀) (A' : ℝ) :
    IsOs X.P 1 ((boxL m C₀ * D) * (A*n^χ)) (parentPlus X g n W C₀ 0 10 A' jk) ∧
    IsOs X.P 1 ((boxL m C₀ * D) * (A*n^χ)) (parentMinus X g n r W C₀ 0 10 A' jk) := by
  have hn₀ : 0 < n := by linarith only [hn]
  obtain ⟨hp,hq⟩ := dist_box_bounds g hn₀ hW hWn hC hr hr' hjk
  unfold parentPlus parentMinus
  simp only [zero_mul,sub_zero]
  exact ⟨tube_point hm hA hD hχ hχ' h hn hC hL _ _ hp,tube_point hm hA hD hχ hχ' h hn hC hL _ _ hq⟩

end FPP3
