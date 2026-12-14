module

public import FPP3.Prism.ArraySquare
public import FPP3.Prism.SubpowerSaving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing of the terminal square along a subpower sequence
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

theorem subpower_terminal (hμ : IsWhiteNoise id μ)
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
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν))) :
    Tendsto (fun j => arraySquare μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j)
      (lastRow (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
        (terminalRatio (axisFluctuation μ id f σ) (n j))) 1) atTop (𝓝 0) := by
  obtain ⟨L,K,hL,hK,hterm⟩ := budget_terminal hμ hpos hrad hf hI hσ ha hb hD hsign
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hu := (tendsto_terminal_error haV hn hsmall (le_refl 1)).const_mul (4*K)
  rw [mul_zero] at hu
  simp only [pow_one] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
    (Eventually.of_forall fun _ => arraySquare_nonneg _ _ _ _ _ _ _ _ _ _ _ _ _) ?_
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop L),
    hn.eventually (eventually_ge_atTop (exp 2)),(tendsto_terminalRatio hsmall).eventually_le_const
      zero_lt_one] with j hB hL' hn' hη'
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨hv,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  have hvar := pow_le_pow_left₀ (haV _) hv 2
  unfold V at hvar
  rw [axisFluctuation,sq_sqrt (variance_nonneg _ _)] at hvar
  have hl := hL.trans hL'
  obtain ⟨_,_,hb,hlogB,hb',_⟩ := row_scale_bounds hp hl hlog hB
  have hη := terminalRatio_pos (haV _) hn'
  have hd := terminal_cutoff hp hl hb hlogB hη hη' (terminalRatio_fourth (haV _) hn')
  let J := lastRow (n j) (recordBudget V (n j)) (terminalRatio V (n j))
  have hr (k) (hk : k ∈ exposureLevels (n j)) :=
    rowRadius_bounds hp hl hb hB hd hη' (le_refl J) hk
  rw [arraySquare_one]
  refine hterm (r := rowRadius (n j) J) (hU _) hs hp hL' hlog hB hvar (hm j) (hxy j)
    (hnear j) (fun k hk => ⟨(hr k hk).1,(hr k hk).2.1,(hr k hk).2.2.1⟩) _ hη hη' ?_
  intro k hk
  rw [(hr k hk).2.2.2.1]
  exact lastRow_ratio hb' hd

end FPP3
