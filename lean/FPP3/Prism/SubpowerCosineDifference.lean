module

public import FPP3.Prism.TripCosineTransfer
public import FPP3.Prism.TripSequence
public import FPP3.Prism.SubpowerHeat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The nonlinear cosine discrepancy vanishes on any subpower sequence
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


theorem subpower_trip_information (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    {n : ℕ → ℝ} {Γ : ℕ → ℕ → RectifiableCurve (Pt 2)}
    {sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ}
    (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun j => log (recordBudget (axisFluctuation μ id f σ) (n j)) /
      (scaleCount (n j) : ℝ)) atTop (𝓝 0))
    (hm : ∀ j, Measurable (sel j))
    (hxy : ∀ j l, (Γ j l).toFun 0 = 0 ∧ (Γ j l).toFun 1 = n j • e₁)
    (hnear : ∀ j ν, NearCurve (convolutionDensity f σ ν) (1 / n j) (Γ j (sel j ν))) :
    ∀ᶠ j in atTop,
      (∑ i ∈ planeIndices (n j), tripInformation μ f σ (n j) (tripMesh (n j)) (Γ j) (sel j) i) ≤
        (planeIndices (n j)).card * (12+1600*log (recordBudget (axisFluctuation μ id f σ) (n j))) := by
  obtain ⟨B₀,_,h⟩ := trip_information_sum hμ hpos hrad hf hI hσ ha hb hsign
  filter_upwards [eventually_trip_scale axisFluctuation_nonneg hn hsmall B₀,
    hn.eventually (eventually_ge_atTop (exp 2))] with k hk hkn
  obtain ⟨hB,hl,hr,hA,hu,hu'⟩ := hk
  have hh := pow_le_pow_left₀ (axisFluctuation_nonneg _) hA 2
  rw [axisFluctuation,sq_sqrt (variance_nonneg _ _)] at hh
  have he := one_div_pos.mpr ((exp_pos _).trans_le hkn)
  exact h (Γ k) (sel k) hB hl hr hh he.le le_rfl hu hu' (hm k) (hxy k) (hnear k)

theorem subpower_cosine_difference (hμ : IsWhiteNoise id μ)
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
    (ht : 0 < τ) (hε : 0 < ε) :
    ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      ∀ {r v : ℕ}, 1 ≤ v → v ≤ r → r ≤ 4 →
        (∑ x ∈ arrayEntries (n j) J, |recordGap μ (U (recordExtent (n j))) s f σ (tripMesh (n j)) (n j) (Γ j) (sel j) (entryCosineDifference (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) v r τ) x|) ≤
          arrayVolume (n j) * ε := by
  obtain ⟨R,hR,hheat⟩ := subpower_column_heat hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  have hi := subpower_trip_information hμ hpos hrad hf hI hσ ha hb hsign hn hsmall hm hxy hnear
  have he := information_scale_limit hn hsmall
  have hu := (he.mul_const (24*(8*τ^2*(4*((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1))+remainderCost (stripEnergy f a b (a/(4*b)) D 1))))).const_mul ((π/2)^2)
  have hv := he.sqrt.const_mul (44800000+34*(cosineBudget τ ((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1)) (freshSquareCost R ((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2)) (5*((π/2)^2*(1073741824 * R)))))
  rw [zero_mul,mul_zero] at hu
  rw [sqrt_zero,mul_zero] at hv
  filter_upwards [hheat,hi,hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2)),
    eventual_regret_depth haV hn hsmall (stripEnergy f a b (a/(4*b)) D 1),
    hu.eventually_le_const (by norm_num : (0:ℝ) < 1/12),hv.eventually_le_const hε]
    with j hheat' hi' hB hL hn' hdepth hsmall' hr
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  intro V' B J r v hψ hψβ hβ'
  have hg := large_cosine_transfer hμ (hU _) hs hf hσ hD ha hb (hm j) hp hL hlog hB
    hdepth.2.1 hψ hψβ hβ' (hheat' hψ hψβ hβ') hR ht hdepth.1 hi' hsmall'
  exact hg.trans (mul_le_mul_of_nonneg_left hr (arrayVolume_nonneg _))

end FPP3
