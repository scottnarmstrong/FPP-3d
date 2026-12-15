module

public import FPP3.Prism.SignedComparison
public import FPP3.Prism.CosineObstruction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A necessary fresh cosine deficit for failure of a lower power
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

theorem freshLoss_lower (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (h : ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
      (∑ x ∈ arrayEntries n J, |tripActual μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (v*entryRadius n x) (entryRadius n x) -
      tripFresh μ (cosineTest τ) U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel x.1 x.2.1 (v*entryRadius n x) (entryRadius n x)|) ≤ arrayVolume n * (c/4))
    (hdef : c ≤ cosineDefect μ f σ a b l n B U Γ sel τ J) :
    arrayVolume n * (c/2) ≤ signedColumn n J (freshLoss μ f σ a b l n B U Γ sel τ) := by
  have he := (abs_le.mp (freshLoss_compare hn hK h)).1
  linarith only [he,mul_le_mul_of_nonneg_left hdef (arrayVolume_nonneg n)]

theorem continuum_subpower_fresh_cosine {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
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
        let F := fun j => freshLoss μ f σ a b s (n j) (B j) (U (recordExtent (n j))) (Γ j) (sel j)
        ∃ c : ℝ, 0 < c ∧ ∀ T : ℝ, 0 < T → ∀ᶠ j in atTop,
          arrayVolume (n j) * c ≤ signedColumn (n j) (J j) (F j T) := by
  intro μ V
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨n,Γ,sel,hlarge,hn,hsmall,hm,hxy,hnear,hi,s,H,I,U,hs,hs',hH,hI',hU,c,hc,hobs⟩ :=
    continuum_subpower_cosine hW hpos hrad hf hI hσ ha hb hD hsign hfail
  refine ⟨n,Γ,sel,hlarge,hn,hsmall,hm,hxy,hnear,hi,s,H,I,U,hs,hs',hH,hI',hU,
    c/2,by positivity,?_⟩
  intro T hT
  have hr := subpower_cosine_transfer hμ hpos hrad hf hI hσ ha hb hD hsign hU
    (by linarith only [hs']) hn hsmall hm hxy hnear hT (by positivity : 0 < c/4)
  filter_upwards [hobs T hT,hr,hn.eventually (eventually_ge_atTop 100),
    (tendsto_scaleCount.comp hn).eventually (eventually_ge_atTop (20:ℝ))] with j hj ht hn' hk
  have hk' : 20 ≤ scaleCount (n j) := by
    change 20 ≤ ((scaleCount (n j)):ℝ) at hk
    exact_mod_cast hk
  exact freshLoss_lower hn' hk' ht hj

end FPP3
