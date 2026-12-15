module

public import FPP3.Prism.RegretDepth
public import FPP3.Prism.SubpowerObstruction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The actual absolute regrets vanish on every subpower sequence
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
variable {i d : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem subpower_total_regret (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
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
    Tendsto (fun j => totalRegret μ f σ a b s (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
      (U (recordExtent (n j))) (Γ j) (sel j)
      (lastRow (n j) (recordBudget (axisFluctuation μ id f σ) (n j))
        (terminalRatio (axisFluctuation μ id f σ) (n j)))) atTop (𝓝 0) := by
  obtain ⟨L,η,θ,_,_,_,hreg⟩ := large_total_regret hμ hpos hrad hf hI hσ ha hb hD hsign s H I hs
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hh := tendsto_information_budget (b := fun j => recordBudget V (n j)) hn hsmall
  have hu := (tendsto_regretBudget (a := fun j => (scaleCount (n j):ℝ))
    (b := fun j => 12+1600*log (recordBudget V (n j)))
    (tendsto_scaleCount.comp hn) hh (stripEnergy f a b (a/(4*b)) D 1) η θ).const_mul 4
  rw [mul_zero] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
    (Eventually.of_forall fun _ => totalRegret_nonneg _ _ _ _ _ _ _ _ _ _ _ _) ?_
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop L),
    hn.eventually (eventually_ge_atTop (exp 2)),
    eventual_regret_depth haV hn hsmall (stripEnergy f a b (a/(4*b)) D 1)] with j hB hL' hn' hdepth
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨hv,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  have hvar := pow_le_pow_left₀ (haV _) hv 2
  unfold V at hvar
  rw [axisFluctuation,sq_sqrt (variance_nonneg _ _)] at hvar
  exact hreg (Γ j) (sel j) hp hL' hlog hB hvar (hm j) (hxy j)
    (hnear j) (hU _) hdepth.1 hdepth.2.1 hdepth.2.2

end FPP3
