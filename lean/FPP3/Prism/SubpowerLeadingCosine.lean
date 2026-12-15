module

public import FPP3.Prism.LeadingScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing transfer error for the linear part of each price increment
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

theorem subpower_leading_cosine (hμ : IsWhiteNoise id μ)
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
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν)))
    (hτ : 0 < τ) (hε : 0 < ε) :
    ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      ∀ {r v : ℕ}, 1 ≤ v → v ≤ r → r ≤ 4 →
        (∑ x ∈ arrayEntries (n j) J, |entrySlopeGap μ (U (recordExtent (n j))) s f σ (tripMesh (n j)) (n j) (Γ j) (sel j) τ 1 (entryPriceSlope (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) v r) x|) ≤ arrayVolume (n j) * ε := by
  obtain ⟨L,R,hL,hest⟩ := large_leading_cosine hμ hpos hrad hf hI hσ ha hb hD hsign s H I hs hτ
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hi := tendsto_information_budget (b := fun j => recordBudget V (n j)) hn hsmall
  have hr := subpower_total_regret hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  have hc := leading_small hi (stripEnergy f a b (a/(4*b)) D 1) τ R hε
  filter_upwards [hbudget,hc,(tendsto_terminalRatio hsmall).eventually_le_const zero_lt_one,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop L),
    hn.eventually (eventually_ge_atTop (exp 2)),
    eventual_regret_depth haV hn hsmall (stripEnergy f a b (a/(4*b)) D 1),
    hi.eventually_le_const zero_lt_one,hr.eventually_le_const zero_lt_one]
    with j hB hcharge hη hL' hn' hdepth hinfo hregret
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨hv,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  have hvar := pow_le_pow_left₀ (haV _) hv 2
  unfold V at hvar
  rw [axisFluctuation,sq_sqrt (variance_nonneg _ _)] at hvar
  rw [div_le_iff₀ (scaleCount_pos hn'),one_mul] at hinfo
  intro V' B J r v hv hv' hr'
  have hh := leading_scales (haV _) hn' (hL.trans hL') hB hη
  refine (hest (Γ j) (sel j) hp hL' hlog hB hvar (hm j) (hxy j)
    (hnear j) (hU _) hh.1 hh.2 hdepth.2.1 hdepth.2.2 hinfo hregret hcharge.1 hv hv' hr').trans ?_
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left hcharge.2 (arrayVolume_nonneg _)

end FPP3
