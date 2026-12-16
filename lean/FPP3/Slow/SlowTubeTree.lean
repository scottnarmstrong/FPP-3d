module

public import FPP3.Braids.TubeDimensions
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Localization trees at a fixed power
-/

public section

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

theorem slow_tube_scale_transfer (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (hn : 0 ≤ n) (hC : 1 ≤ C₀)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ))
    (ht : n ≤ t) (ht' : t ≤ boxL m C₀*n) :
    w^2 ≤ Λ*t*(D*A*t^χ) ∧ D*A*t^χ ≤ (boxL m C₀*D)*(A*n^χ) := by
  have ha := zero_le_one.trans hA
  have hda := zero_le_one.trans (one_le_mul_of_one_le_of_one_le hD hA)
  have hc := one_le_boxL (m := m) (zero_le_one.trans hC)
  have hχ₀ : 0 ≤ χ := by linarith only [hχ]
  constructor
  · exact hw.trans (mul_le_mul (mul_le_mul_of_nonneg_left ht hΛ)
      (mul_le_mul (le_mul_of_one_le_left ha hD) (rpow_le_rpow hn ht hχ₀)
        (by positivity) hda) (by positivity) (mul_nonneg hΛ (hn.trans ht)))
  · have hh := (rpow_le_rpow (hn.trans ht) ht' hχ₀).trans (dilation_power_le hn hc hχ')
    linarith only [mul_le_mul_of_nonneg_left hh hda]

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

theorem slow_tube_tree (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hn' : n ≤ L) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ))
    (he : ‖e‖ = 1) (hB : IsRectBox B (x + (n/16) • e))
    (hdiam : ∀ z ∈ B, ∀ z' ∈ B, dist z z' ≤ n/16/8)
    (hline : ∀ z ∈ B, infDist z (Set.range fun s : ℝ => x + s • e) ≤ √m*W) :
    IsOs X.P 1 ((connectionBudget m χ b (256*(m:ℝ)) * D) * (A*n^χ))
      (fun ω => ⨆ z : B, (X.passTime ω x z - ⟪(z : Pt m) - x, e⟫)) := by
  have h₀ := one_le_mul_of_one_le_of_one_le hD hA
  have h₁ := zero_lt_one.trans_le h₀
  have hn₀ : 0 < n := by linarith only [hn]
  have hχ₀ : 0 ≤ χ := by linarith only [hχ]
  have hκ : 1 ≤ D*A*(n/16)^χ := one_le_mul_of_one_le_of_one_le h₀
    (one_le_rpow (by linarith only [hn]) hχ₀)
  have hc := connectionBudget_pos m hχ hb
    (by positivity : 0 ≤ 256*(m:ℝ))
  have hs := tree_supremum hm h₁ hχ le_rfl h
    (by linarith only [hn] : 16 ≤ n/16) (by linarith only [hn,hn']) hκ hb hb'
    (by positivity) (tube_width_control hA hD hχ' hn₀ hWQ m) he hB hdiam hline
  refine hs.mono_scale zero_le_one (mul_pos hc (zero_lt_one.trans_le hκ)) ?_
  have hpow := rpow_le_rpow (by positivity : 0 ≤ n/16)
    (by linarith only [hn] : n/16 ≤ n) hχ₀
  linarith only [mul_le_mul_of_nonneg_left hpow (mul_pos hc h₁).le]

theorem slow_tube_trees (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hn' : n ≤ L) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ))
    (hW : 0 < W) (hε : 2*√m*W ≤ n/500)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (C₀ : ℝ) (jk : ℕ × (Fin m → ℤ)) :
    IsOs X.P 1 ((connectionBudget m χ b (256*(m:ℝ)) * D) * (A*n^χ)) (treePlus X g n W C₀ jk) ∧
    IsOs X.P 1 ((connectionBudget m χ b (256*(m:ℝ)) * D) * (A*n^χ)) (treeMinus X g n W C₀ jk) := by
  have hn₀ : 0 ≤ n := by linarith only [hn]
  have hB := isRectBox_box g (C₀ := C₀) hn₀ hW.le jk
  have hd := box_diam g (C₀ := C₀) hW.le hε jk
  constructor
  · exact slow_tube_tree hm hA hD hχ hχ' h hn hn' hb hb' hWQ
      (by rw [norm_neg,norm_frameDir] : ‖-frameDir g‖ = 1)
      (by rw [plusPt_add]; exact hB) hd
      (fun _ hz => infDist_line_plus_le g hW.le jk hz)
  · exact slow_tube_tree hm hA hD hχ hχ' h hn hn' hb hb' hWQ (norm_frameDir g)
      (by rw [minusPt_add]; exact hB) hd
      (fun _ hz => infDist_line_minus_le g hW.le jk hz)

theorem slow_tube_point (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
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

theorem slow_tube_parents (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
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
  exact ⟨slow_tube_point hm hA hD hχ hχ' h hn hC hL _ _ hp,slow_tube_point hm hA hD hχ hχ' h hn hC hL _ _ hq⟩

end

end FPP3
