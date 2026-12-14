module

public import FPP3.Prism.BudgetSaving
public import FPP3.Prism.SubpowerTerminal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive first-row charge on a subpower sequence

The sum of the reference root second moment and the mean
absolute regret cannot vanish. Only the latter still requires
control in the original experiment.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem first_error_limit {n : ℕ → ℝ} {V : ℝ → ℝ} (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget V (n j)) / (scaleCount (n j) : ℝ))
      atTop (𝓝 0)) (A C : ℝ) :
    Tendsto (fun j => 2 * (C * rowTilt (n j) (recordBudget V (n j))) +
      (1 / log (n j)^100)*(√A/4)) atTop (𝓝 0) := by
  have hh := (hsmall.sqrt.const_mul C).const_mul 2
  rw [sqrt_zero,mul_zero,mul_zero] at hh
  have hl := tendsto_log_atTop.comp hn
  have hs : Tendsto (fun j => 1 / log (n j)^100) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_pow_atTop (by decide : 100 ≠ 0) |>.comp hl)
  have he := hh.add (hs.mul_const (√A/4))
  rw [zero_mul,add_zero] at he
  exact he

theorem subpower_first_charge (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    {U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
    (hU : ∀ M, CellFamily s H I (U M)) (hs : s ≤ 1)
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    (hxy : ∀ j l, (Γ j l).toFun 0 = 0 ∧ (Γ j l).toFun 1 = n j • e₁)
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν)))
    {A : ℝ} (hA : 0 < A) (hsav : ∀ᶠ j in atTop, FirstLevelSaving μ f σ a b s A (n j)
      (recordBudget (axisFluctuation μ id f σ) (n j)) (U (recordExtent (n j))) (Γ j) (sel j)) :
    ∀ᶠ j in atTop, savingProbability * (√A/4) / 2 ≤
      2 * √(arraySquare μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j) 0 1) +
        arrayRegret μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j) 0 2 := by
  obtain ⟨L,_,hterm⟩ := budget_saving hμ hpos hrad hf hI hσ ha hb hD hsign
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  have hu := first_error_limit hn hsmall A (rowCharge f a b (a/(4*b)) D)
  have hpos' := savingProbability_pos
  filter_upwards [hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop L),
    hn.eventually (eventually_ge_atTop (exp 2)),hsav,hu.eventually_le_const
      (show 0 < savingProbability * (√A/4) / 2 by positivity)] with j hB hL' hn' hsav' herr
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨hv,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  have hvar := pow_le_pow_left₀ (haV _) hv 2
  unfold V at hvar
  rw [axisFluctuation,sq_sqrt (variance_nonneg _ _)] at hvar
  have he := hterm (hU _) hs hA hp hL' hlog hB hvar (hm j) (hxy j) (hnear j) hsav'
  linarith only [he,herr]

end FPP3
