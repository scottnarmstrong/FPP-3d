module

public import FPP3.Braids.TubeCurvature
public import FPP3.Braids.UniformBoxes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Endpoint geometry and transport of the record budget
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
variable {B' : Set (Pt m)} {u v z : Pt m}

theorem tube_dimensions (hn : 0 ≤ n) (hC : 1 ≤ C₀) (m : ℕ) :
    n ≤ 2*C₀*n ∧ 2*C₀*n ≤ boxL m C₀*n ∧ 4*n ≤ boxL m C₀*n := by
  have hc := zero_le_one.trans hC
  have he : 0 ≤ √m*(C₀+2) := by positivity
  unfold boxL
  exact ⟨le_mul_of_one_le_left hn (by linarith only [hC]),
    mul_le_mul_of_nonneg_right (by linarith only [he,hC]) hn,
    mul_le_mul_of_nonneg_right (by linarith only [he,hC]) hn⟩

theorem tube_scale_transfer (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (hn : 0 ≤ n) (hC : 1 ≤ C₀)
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

theorem tube_anchor_frame (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (n C₀ r : ℝ) :
    anchorA g n C₀ + (2*C₀*n) • frameDir g = g 0 ∧
    anchorB g n r C₀ + (2*C₀*n) • (-frameDir g) = g (r • e₁) ∧
    g (r • e₁) - g 0 = r • frameDir g ∧
    ⟪anchorB g n r C₀ - anchorA g n C₀,frameDir g⟫ = r + 4*C₀*n := by
  refine ⟨?_,?_,?_,?_⟩
  · rw [anchorA,frameDir,← map_smul,← frame_add,← add_smul]
    simp
  · rw [anchorB,frameDir,smul_neg,← map_smul,← map_neg,← frame_add,← sub_eq_add_neg,
      ← sub_smul,add_sub_cancel_right]
  · rw [frame_sub,sub_zero,map_smul,frameDir]
  · rw [anchorB,anchorA,inner_frameDir,← sub_smul,Pt.lon_smul,Pt.lon_e₁]
    ring

end FPP3
