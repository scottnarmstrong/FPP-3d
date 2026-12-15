module

public import FPP3.Prism.SubpowerLossTaylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linear innovation obstruction from failure of positive fluctuations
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


theorem columnLossPair_lower
    (h₁ : arrayVolume n * c ≤ signedColumn n J (correctedLoss μ f σ a b l n B U Γ sel τ))
    (h₂ : ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
      (∑ x ∈ arrayEntries n J, |correctedLoss μ f σ a b l n B U Γ sel τ v x - columnLossPair μ f σ a b l n B U Γ sel τ v x|) ≤ arrayVolume n * (c/4)) :
    arrayVolume n * (c/2) ≤ signedColumn n J (columnLossPair μ f σ a b l n B U Γ sel τ) := by
  have hh := signedColumn_compare_abs (F := correctedLoss μ f σ a b l n B U Γ sel τ) (F' := columnLossPair μ f σ a b l n B U Γ sel τ) h₂
  linarith only [h₁,(abs_le.mp hh).2]

theorem continuum_subpower_linear {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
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
      ∃ (s H I : ℝ) (U : ∀ M, BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)),
        0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧
        (∀ M, CellFamily s H I (U M)) ∧
        let B := fun j => recordBudget V (n j)
        let J := fun j => lastRow (n j) (B j) (terminalRatio V (n j))
        let F := fun j => columnLossPair μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j)
        ∃ c : ℝ, 0 < c ∧ ∀ᶠ T in atTop, ∀ᶠ j in atTop,
          arrayVolume (n j) * c ≤ signedColumn (n j) (J j) (F j T) := by
  intro μ V
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨n,Γ,sel,hlarge,hn,hsmall,hm,hxy,hnear,hi,s,H,I,U,hs,hs',hH,hI',hU,c,hc,hobs⟩ :=
    continuum_subpower_corrected_cosine hW hpos hrad hf hI hσ ha hb hD hsign hfail
  refine ⟨n,Γ,sel,hlarge,hn,hsmall,hm,hxy,hnear,hi,s,H,I,U,hs,hs',hH,hI',hU,
    c/2,by positivity,?_⟩
  have hr := subpower_loss_taylor hμ hpos hrad hf hI hσ ha hb hD hsign hU
    (by linarith only [hs']) hn hsmall hm hxy hnear (c/4) (by positivity)
  filter_upwards [hr,hobs] with T ht hh
  filter_upwards [hh,ht] with j hj ht'
  exact columnLossPair_lower hj ht'

end FPP3
