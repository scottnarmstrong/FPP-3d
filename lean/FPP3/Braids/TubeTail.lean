module

public import FPP3.Braids.CriticalWidth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian outer-measure bound for any family of admissible radii
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ : ℝ} {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

theorem tube_tail [IsProbabilityMeasure P] {U : Ω → ℝ} {E : Set Ω}
    (hC : 0 < C) (hM : 0 < M) (hn : 0 < n) (hH : 0 ≤ H)
    (hU : IsOs P 1 (C*recordScale M j n) U)
    (h : ∀ ω ∈ E, ∃ y : ℝ, H * recordWidth M j n ≤ y ∧ y^2 ≤ n * U ω) :
    P E ≤ ENNReal.ofReal (2 * exp (-(H^2/C))) := by
  have hp := recordScale_pos hM j hn
  have hw := recordWidth_pos hM j hn
  have ht := measure_ge_le_of_isOs hU zero_lt_one (mul_pos hC hp)
    (by positivity : 0 ≤ H^2/C)
  rw [rpow_one] at ht
  refine (measure_mono ?_).trans ht
  intro ω hω
  obtain ⟨y,hy,hy'⟩ := h ω hω
  have hs := (pow_le_pow_left₀ (mul_nonneg hH hw.le) hy 2).trans hy'
  rw [mul_pow,recordWidth_square hM j hn] at hs
  change C * recordScale M j n * (H^2/C) ≤ U ω
  rw [mul_comm C,mul_assoc,mul_div_cancel₀ _ hC.ne']
  exact le_of_mul_le_mul_left (by linarith only [hs]) hn

end FPP3
