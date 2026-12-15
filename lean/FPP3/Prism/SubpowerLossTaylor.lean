module

public import FPP3.Prism.LargeLossSum
public import FPP3.Prism.SubpowerMixedTail
public import FPP3.Prism.SubpowerMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Negligibility of the nonlinear Taylor error in the ordered limits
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
open Filter IsotropicVariance.Paper.Proofs
open scoped Topology


theorem subpower_loss_taylor (hμ : IsWhiteNoise id μ)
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
    ∀ ε : ℝ, 0 < ε → ∀ᶠ τ in atTop, ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
        (∑ x ∈ arrayEntries (n j) J, |correctedLoss μ f σ a b s (n j) B (U (recordExtent (n j))) (Γ j) (sel j) τ v x - columnLossPair μ f σ a b s (n j) B (U (recordExtent (n j))) (Γ j) (sel j) τ v x|) ≤ arrayVolume (n j) * ε := by
  intro ε hε
  obtain ⟨R,_,hpow⟩ := subpower_column_moments hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear
  have htail := subpower_mixed_tail hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear
    (ε/8) (by positivity)
  let A := freshFourthCost (remainderCost (stripEnergy f a b (a/(4*b)) D 1)) R ((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2)
  have htend : Tendsto (fun τ : ℝ => 2/τ^2 * A) atTop (𝓝 0) := by
    simpa only [zero_mul] using
      (((tendsto_pow_atTop (by decide : 2 ≠ 0)).const_div_atTop (2:ℝ)).mul_const A)
  filter_upwards [htail,eventually_gt_atTop (0:ℝ),
    htend.eventually (ge_mem_nhds (by positivity : 0 < ε/2))] with τ ht hτ hR
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hpow,ht,hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2))]
    with j hpow' ht' hB hL hn'
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  intro V' B J v hv hv'
  have ht₀ := ht' (r := v+1) hv (by omega) (by omega)
  have hc := (hpow' (r := v+1) hv (by omega) (by omega)).2.2
  simp only [Nat.cast_add,Nat.cast_one] at ht₀ hc
  exact large_loss_sum (Γ := Γ j) hμ (hU _) hs hf hσ hD ha hb (hm j) hτ hp hL hlog hB hv hv'
    ht₀ hc hR

end FPP3
