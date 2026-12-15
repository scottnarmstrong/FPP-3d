module

public import FPP3.Prism.LargeSignedCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing upper bound for the signed Gaussian correction
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem correction_scale_limit {d : ℕ → ℝ} (hd : Tendsto d atTop (𝓝 0)) (E K : ℝ)
    (hε : 0 < ε) :
    ∀ᶠ τ in atTop, ∀ᶠ j in atTop,
      K^2/(2*τ^2) + E*(3*d j)/2 ≤ ε := by
  have ht : Tendsto (fun τ : ℝ => K^2/(2*τ^2)) atTop (𝓝 0) :=
    ((tendsto_pow_atTop (by decide : 2 ≠ 0)).const_mul_atTop
      (by norm_num : (0 : ℝ) < 2)).const_div_atTop _
  have hs := ((hd.const_mul 3).const_mul E).div_const 2
  rw [mul_zero,mul_zero,zero_div] at hs
  filter_upwards [ht.eventually_le_const (half_pos hε)] with τ hτ
  filter_upwards [hs.eventually_le_const (half_pos hε)] with j hj
  exact (add_le_add hτ hj).trans_eq (add_halves ε)

theorem subpower_signed_correction (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    {U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
    (hU : ∀ M, CellFamily s H I (U M)) (hs : s ≤ 1)
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    (hε : 0 < ε) :
    ∀ᶠ τ in atTop, ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      signedColumn (n j) J (columnCorrection μ (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) τ) ≤ arrayVolume (n j) * ε := by
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hd := tendsto_terminalRatio hsmall
  have ht := correction_scale_limit hd (((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1)) + 2*((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2)^2)
    ((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1)) hε
  filter_upwards [ht,eventually_gt_atTop (0:ℝ)] with τ hτ' hτ
  filter_upwards [hτ',recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0:ℝ) < 1),
    (tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2)),
    hd.eventually_le_const zero_lt_one] with j hj hB hL hn' hη'
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  obtain ⟨_,_,hB',hLB,_⟩ := row_scale_bounds hp hL hlog hB
  have hη := terminal_cutoff hp hL hB' hLB (terminalRatio_pos (haV _) hn') hη'
    (terminalRatio_fourth (haV _) hn')
  exact (large_signed_correction (Γ := Γ j) hμ (hU _) hs hf hσ hD ha hb (hm j) hτ
    hp hL hlog hB hη hη').trans (mul_le_mul_of_nonneg_left hj (arrayVolume_nonneg _))

end FPP3
