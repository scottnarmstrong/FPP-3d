module

public import FPP3.Prism.ColumnLeadingCosine
public import FPP3.Prism.LargeColumnHeat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The leading cosine bound on long trips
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

theorem large_leading_cosine (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (l H I : ℝ) (hl : l ≤ 1) (hτ : 0 < τ) :
    ∃ L₀ R : ℝ, 2048 ≤ L₀ ∧ ∀ {n B : ℝ} {U : BoxGrid (recordExtent n) → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      0 < n → L₀ ≤ log n → 1 + log (2 + n) ≤ B → B ^ 11000 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      CellFamily l H I U → ∀ {J : ℕ}, J + youngLevel n ≤ scaleCount n →
      (∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k) → rowSize n J ≤ B^1100 →
      √(4*stripEnergy f a b (a/(4*b)) D 1) * rowSize n J ≤ B^1100/4 →
      12 + 1600 * log B ≤ (scaleCount n:ℝ) →
      totalRegret μ f σ a b l n B U Γ sel J ≤ 1 →
      (π/2)^2 * ((44800000*((12+1600*log B)/(scaleCount n:ℝ))) * (24*(16*τ^2*(leadingSize (stripEnergy f a b (a/(4*b)) D 1))))) ≤ 1 / 12 →
      ∀ {r v : ℕ}, 1 ≤ v → v ≤ r → r ≤ 4 →
        (∑ x ∈ arrayEntries n J, |entrySlopeGap μ U l f σ (tripMesh n) n Γ sel τ 1 (entryPriceSlope U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n v r) x|) ≤
      arrayVolume n * R * √(44800000*((12+1600*log B)/(scaleCount n:ℝ))) := by
  obtain ⟨L₁,hL₁,hc₁⟩ := large_contact hμ hrad hf hI hσ ha hb hD l H I
  obtain ⟨L₂,_,hc₂⟩ := large_fraction hμ hpos hrad hf hI hσ ha hb hD hsign l H I
  obtain ⟨L₃,_,hc₃⟩ := trip_information_sum hμ hpos hrad hf hI hσ ha hb hsign
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  have hE := stripEnergy_nonneg f D ha hb'.le hc (by norm_num : (0:ℝ) ≤ 1)
  have hcurv := pathCurvature_nonneg f ha hb'.le ((abs_nonneg _).trans (hD 0).1)
  obtain ⟨θ,η,hchoice⟩ := slopeChoice_exists hE
    (by positivity : 0 ≤ pathCurvature f a b D + 4*(stripEnergy f a b (a/(4*b)) D 1))
  let L₀ := max L₁ (max L₂ (max L₃ (max b ((b+1)/a))))
  refine ⟨L₀,leadingBudget (stripEnergy f a b (a/(4*b)) D 1) τ η θ,hL₁.trans (le_max_left _ _),?_⟩
  intro n B U Γ sel hn hbig hlog hBn hv hsel hxy hnear hU J hdepth hk hS hsize hLK hregret hs r v hψ hψβ hβ'
  unfold L₀ at hbig
  simp only [max_le_iff] at hbig
  obtain ⟨h₁,h₂,h₃,hbB,haB⟩ := hbig
  have hL := hL₁.trans h₁
  obtain ⟨_,_,hB,_,_,_,hn₈,_,hu',hu,_,_⟩ := row_scale_bounds hn hL hlog hBn
  have hcontact := hc₁ Γ sel hn h₁ hlog hBn hxy hnear hU
  have hfraction := hc₂ Γ sel hn h₂ hlog hBn hv hsel hxy hnear hU hl
  have hinfo := hc₃ Γ sel (h₃.trans hB) hlog hn₈ hv (one_div_pos.mpr hn).le
    le_rfl hu hu' hsel hxy hnear
  exact column_leading_cosine hμ hpos hf hσ ha hb hD hU hl hsel hn hL hlog hBn
    (hbB.trans hB) (haB.trans hB) hchoice hS hsize hdepth hk hcontact hfraction hinfo
    hLK hregret hτ hs hψ hψβ hβ'

end FPP3
