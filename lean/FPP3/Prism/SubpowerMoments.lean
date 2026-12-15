module

public import FPP3.Prism.TripPower
public import FPP3.Prism.SubpowerHeat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh second and fourth moment bounds on subpower sequences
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

theorem subpower_column_moments (hμ : IsWhiteNoise id μ)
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
    ∃ R : ℝ, 0 ≤ R ∧ ∀ᶠ j in atTop,
      let V := axisFluctuation μ id f σ
      let B := recordBudget V (n j)
      let J := lastRow (n j) B (terminalRatio V (n j))
      ∀ {r v : ℕ}, 1 ≤ v → v ≤ r → r ≤ 4 →
        ColumnHeat (μ.prod (normalVector (BoxGrid (recordExtent (n j))))) (boxPoint s)
          (n j) J R (columnRemainder (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100)
            (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) v r) ∧
        (∑ x ∈ arrayEntries (n j) J, freshPower (μ.prod (normalVector (BoxGrid (recordExtent (n j))))) (columnRemainder (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) v r x) 2) ≤ arrayVolume (n j) * freshSquareCost R ((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2) ∧
        (∑ x ∈ arrayEntries (n j) J, freshPower (μ.prod (normalVector (BoxGrid (recordExtent (n j))))) (columnRemainder (U (recordExtent (n j))) s f σ (B^1100) (1/(n j)^100) (B^5) (a/(4*b)) (tripMesh (n j)) (n j) (Γ j) (sel j) v r x) 4) ≤ arrayVolume (n j) * freshFourthCost (remainderCost (stripEnergy f a b (a/(4*b)) D 1)) R ((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2) := by
  obtain ⟨R,hR,hheat⟩ := subpower_column_heat hμ hpos hrad hf hI hσ ha hb hD hsign hU hs hn hsmall hm hxy hnear
  refine ⟨R,hR,?_⟩
  let V := axisFluctuation μ id f σ
  have haV : ∀ r, 0 ≤ V r := axisFluctuation_nonneg
  have hbudget := recordBudget_subpower haV hn hsmall 11000 (by norm_num : (0 : ℝ) < 1)
  filter_upwards [hheat,hbudget,(tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048),
    hn.eventually (eventually_ge_atTop (exp 2)),
    eventual_regret_depth haV hn hsmall (stripEnergy f a b (a/(4*b)) D 1)]
    with j hheat' hB hL hn' hdepth
  rw [rpow_one,rpow_ofNat] at hB
  have hp := (exp_pos _).trans_le hn'
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates (haV _) hn'
  intro V' B J r v hψ hψβ hβ'
  have he := hheat' hψ hψβ hβ'
  exact ⟨he,large_column_power hμ (hU _) hs hf hσ hD ha hb (hm j) hp hL hlog hB
    hdepth.2.1 hψ hψβ hβ' he⟩

end FPP3
