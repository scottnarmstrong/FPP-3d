module

public import FPP3.Braids.TreeSupremum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The tree estimate with the extended profile on one tube box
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

theorem tube_width_control (hA : 1 ≤ A) (hD : 1 ≤ D) (hχ' : χ ≤ 1)
    (hn : 0 < n) (hWQ : W^2 = n*(A*n^χ)) (m : ℕ) :
    (√m*W)^2 ≤ (256*(m:ℝ))*(n/16)*(D*A*(n/16)^χ) := by
  have hp := zero_lt_one.trans_le hA
  have hD₀ := zero_lt_one.trans_le hD
  refine width_scale_le (by positivity) hχ' hn.le (Nat.cast_nonneg _) ?_
  rw [mul_pow,Real.sq_sqrt (Nat.cast_nonneg _),hWQ]
  calc
    _ = (m:ℝ)*n*(A*n^χ) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
      (le_mul_of_one_le_left hp.le hD) (by positivity)) (by positivity)

theorem tube_tree (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hn' : n ≤ L) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ))
    (he : ‖e‖ = 1) (hB : IsRectBox B (x + (n/16) • e))
    (hdiam : ∀ z ∈ B, ∀ z' ∈ B, dist z z' ≤ n/16/8)
    (hline : ∀ z ∈ B, infDist z (Set.range fun s : ℝ => x + s • e) ≤ √m*W) :
    IsOs X.P 1 ((connectionBudget m (3/10) b (256*(m:ℝ)) * D) * (A*n^χ))
      (fun ω => ⨆ z : B, (X.passTime ω x z - ⟪(z : Pt m) - x, e⟫)) := by
  have h₀ := one_le_mul_of_one_le_of_one_le hD hA
  have h₁ := zero_lt_one.trans_le h₀
  have hn₀ : 0 < n := by linarith only [hn]
  have hχ₀ : 0 ≤ χ := by linarith only [hχ]
  have hκ : 1 ≤ D*A*(n/16)^χ := one_le_mul_of_one_le_of_one_le h₀
    (one_le_rpow (by linarith only [hn]) hχ₀)
  have hc := connectionBudget_pos m (by norm_num : (0:ℝ) < 3/10) hb
    (by positivity : 0 ≤ 256*(m:ℝ))
  have hs := tree_supremum hm h₁ (by norm_num : (0:ℝ) < 3/10) hχ h
    (by linarith only [hn] : 16 ≤ n/16) (by linarith only [hn,hn']) hκ hb hb'
    (by positivity) (tube_width_control hA hD hχ' hn₀ hWQ m) he hB hdiam hline
  refine hs.mono_scale zero_le_one (mul_pos hc (zero_lt_one.trans_le hκ)) ?_
  have hpow := rpow_le_rpow (by positivity : 0 ≤ n/16)
    (by linarith only [hn] : n/16 ≤ n) hχ₀
  linarith only [mul_le_mul_of_nonneg_left hpow (mul_pos hc h₁).le]

end FPP3
