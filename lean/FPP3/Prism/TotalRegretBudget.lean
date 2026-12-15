module

public import FPP3.Prism.RegretColumnBudget
public import FPP3.Prism.ArrayMismatch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All four ages in the signed transport argument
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

theorem totalRegret_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (a b l n B : ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (J : ℕ) :
    0 ≤ totalRegret μ f σ a b l n B U Γ sel J :=
  Finset.sum_nonneg fun j _ => rowRegret_nonneg _ _ _ _ _ _ _ _ _ _ _ j

theorem totalRegret_budget (hμ : IsWhiteNoise id μ)
    (hpos : ∀ x, 0 ≤ f x)
    (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hsel : Measurable sel)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1 + log (2 + n) ≤ B) (hBn : B^11000 ≤ n)
    (hbB : b ≤ B) (haB : (b+1)/a ≤ B)
    (hchoice : SlopeChoice (stripEnergy f a b (a/(4*b)) D 1) (pathCurvature f a b D + 4*(stripEnergy f a b (a/(4*b)) D 1)) θ η)
    (hS : rowSize n J ≤ B^1100) (hsize : √(4*stripEnergy f a b (a/(4*b)) D 1) * rowSize n J ≤ B^1100/4)
    (hdepth : J ≤ scaleCount n)
    (hcontact : ∃ (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing (BoxGrid M))),
        MeasurableSet G ∧ MeasurableSet A ∧
        (∀ ν ∈ G, let γ := Γ (sel ν)
          γ.toFun 0 = 0 ∧ γ.toFun 1 = n • e₁ ∧
          NearCurve (convolutionDensity f σ ν) (1/n) γ ∧ Aligned γ (B^5) (a/(4*b)) (a/(8*b))) ∧
        (∀ z ∉ A, GoodDraw U (log n) z) ∧
        ∀ k ∈ exposureLevels n, ∀ j : ℕ,
          meanContact μ f b (a/(4*b)) (B^5) (1/n) (tripMesh n) D H (log n) (B^1100) (1/n^100) G A k / rowSize n j ≤ (1/((scaleCount n):ℝ)^2))
    (hfraction : ∀ k ∈ exposureLevels n,
        (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel k (planeStart n+i)) /
          ((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n (tripMesh n) Γ sel i) ≤ (planeIndices n).card*(12 + 1600 * log B)) :
    totalRegret μ f σ a b l n B U Γ sel J ≤ 4*regretBudget (stripEnergy f a b (a/(4*b)) D 1) η θ ((scaleCount n):ℝ) (12 + 1600 * log B) := by
  have hh (β : ℝ) (hβ : 1 ≤ β) (hβ' : β ≤ 4) (hint : ∃ d : ℕ, β = d) :=
    regret_column_budget hμ hpos hf hσ ha hb hD hU hl hsel hn hL hlog hBn hbB haB hchoice hS hsize hdepth hcontact hfraction hinfo hβ hβ' hint
  unfold totalRegret rowRegret
  simp only [Finset.sum_add_distrib]
  linarith only [hh 1 le_rfl (by norm_num) ⟨1,by norm_num⟩,
    hh 2 (by norm_num) (by norm_num) ⟨2,by norm_num⟩,
    hh 3 (by norm_num) (by norm_num) ⟨3,by norm_num⟩,
    hh 4 (by norm_num) le_rfl ⟨4,by norm_num⟩]

end FPP3
