module

public import FPP3.Prism.SubpowerFirst
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint endpoint consequences of a failed lower power

The first estimate includes the actual regret charge. Closing
that charge and transporting the squares across the array remain
necessary to turn this result into the lower exponent.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b D : ℝ}

theorem continuum_subpower_endpoints {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 → n ^ ε ≤
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P)) :
    let μ := P.map W
    let V := axisFluctuation μ id f σ
    ∃ (n : ℕ → ℝ) (Γ : ℕ → ℕ → RectifiableCurve (Pt 2))
      (sel : ℕ → WhiteNoiseConfig (Pt 2) → ℕ),
      (∀ k, exp 2 ≤ n k) ∧ Tendsto n atTop atTop ∧
      Tendsto (fun k => log (recordBudget V (n k)) / (scaleCount (n k) : ℝ)) atTop (𝓝 0) ∧
      (∀ k, Measurable (sel k)) ∧ (∀ k j, (Γ k j).toFun 0 = 0 ∧ (Γ k j).toFun 1 = n k • e₁) ∧
      (∀ k ν, NearCurve (convolutionDensity f σ ν) (1 / n k) (Γ k (sel k ν))) ∧
      Tendsto (fun k => informationPerScale μ f σ (n k) (Γ k) (sel k)) atTop (𝓝 0) ∧
      ∃ (s H I A : ℝ) (U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)),
        0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧ 0 < A ∧
        (∀ M, CellFamily s H I (U M)) ∧
        (∀ᶠ j in atTop, savingProbability * (√A/4) / 2 ≤
          2 * √(arraySquare μ f σ a b s (n j) (recordBudget V (n j))
            (U (recordExtent (n j))) (Γ j) (sel j) 0 1) +
          arrayRegret μ f σ a b s (n j) (recordBudget V (n j))
            (U (recordExtent (n j))) (Γ j) (sel j) 0 2) ∧
        Tendsto (fun j => arraySquare μ f σ a b s (n j) (recordBudget V (n j))
            (U (recordExtent (n j))) (Γ j) (sel j)
            (lastRow (n j) (recordBudget V (n j)) (terminalRatio V (n j))) 1)
          atTop (𝓝 0) := by
  intro μ V
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨n,Γ,sel,h₀,hn,hsmall,hm,hxy,hnear,hinfo,s,H,I,A,U,hs,hs',hH,hI',hA,hU,hsave⟩ :=
    continuum_subpower_saving hW hpos hrad hf hI hσ ha hb hD hsign hfail
  have hs₁ : s ≤ 1 := by linarith
  refine ⟨n,Γ,sel,h₀,hn,hsmall,hm,hxy,hnear,hinfo,s,H,I,A,U,hs,hs',hH,hI',hA,hU,?_,?_⟩
  · exact subpower_first_charge hμ hpos hrad hf hI hσ ha hb (fun z => (hD z).1)
      hsign hU hs₁ hn hsmall hm hxy hnear hA hsave
  exact subpower_terminal hμ hpos hrad hf hI hσ ha hb (fun z => (hD z).1)
    hsign hU hs₁ hn hsmall hm hxy hnear

end FPP3
