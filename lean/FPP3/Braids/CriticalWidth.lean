module

public import FPP3.Braids.TubeRadius
public import FPP3.Braids.ExtendedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform smallness of the relative width at every fixed length ratio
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

theorem recordWidth_square (hM : 0 < M) (j : ℕ) (hs : 0 < s) :
    recordWidth M j s ^ 2 = s * recordScale M j s :=
  sq_sqrt (mul_nonneg hs.le (recordScale_pos hM _ hs).le)

theorem recordScale_dilate (hM : 0 < M) (j : ℕ) (hs : 0 < s) (ht : 0 < t)
    (hd : 1 ≤ d) (hst : s ≤ d*t) : recordScale M j s ≤ d*recordScale M j t := by
  have ha := recordAmplitude_pos hM j
  have hχ : criticalIndex j ≤ 1 := by linarith only [(criticalIndex_bounds j).2]
  have hh := (rpow_le_rpow hs.le hst (criticalIndex_pos j).le).trans (dilation_power_le ht.le hd hχ)
  unfold recordScale
  linarith only [mul_le_mul_of_nonneg_left hh ha.le]

theorem recordWidth_dilate (hM : 0 < M) (j : ℕ) (hs : 0 < s) (ht : 0 < t)
    (hd : 1 ≤ d) (hst : s ≤ d*t) : recordWidth M j s ≤ d*recordWidth M j t := by
  have hd₀ := zero_lt_one.trans_le hd
  refine le_of_sq_le_sq ?_ (mul_nonneg hd₀.le (recordWidth_pos hM j ht).le)
  rw [mul_pow,recordWidth_square hM j hs,recordWidth_square hM j ht]
  have hh := mul_le_mul hst (recordScale_dilate hM j hs ht hd hst)
    (recordScale_pos hM j hs).le (mul_pos hd₀ ht).le
  linarith only [hh]

theorem critical_relative_width (h : CriticalRecords P F M L)
    (hc : 0 < c) (d : ℝ) (hε : 0 < ε) :
    ∀ᶠ j in atTop, ∀ n ∈ Icc (c*(L j)) (d*(L j)), 256 ≤ n ∧ recordWidth M j n ≤ ε*n := by
  have hd := le_max_left (1:ℝ) d
  have hd₀ := zero_lt_one.trans_le hd
  have hl := Tendsto.const_mul_atTop hc (tendsto_critical_length h)
  have hw := (critical_width_ratio h).const_mul (max 1 d)
  rw [mul_zero] at hw
  filter_upwards [hl.eventually (eventually_ge_atTop (256:ℝ)),
    hw.eventually (ge_mem_nhds (mul_pos hε hc))] with j hj hq
  intro n hn
  have hn₁ := hj.trans hn.1
  have hn₀ : 0 < n := by linarith only [hn₁]
  have ht := critical_length_pos h j
  have hs := recordWidth_dilate h.1 j hn₀ ht hd (hn.2.trans
    (mul_le_mul_of_nonneg_right (le_max_right _ _) ht.le))
  rw [← mul_div_assoc,div_le_iff₀ ht] at hq
  exact ⟨hn₁,hs.trans (hq.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hn.1 hε.le))⟩

end FPP3
