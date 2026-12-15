module

public import FPP3.Prism.EntryComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A summable bound as the innovation amplitude decreases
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
variable {K : ℝ} {X : Finset (ℕ × ℕ × ℕ)}
    {g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}
    {g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ}


theorem comparison_tilt (ht : 0 < t) (hZ : 0 < Z) (L : ℝ)
    (hs : (π/2)^2 * (Z * (24*L)) ≤ 1 / 12) :
    (π/2)^2 * ((√Z/√t)^2 * (24*(t*L))) ≤ 1 / 12 := by
  rw [div_pow (√Z),sq_sqrt hZ.le,sq_sqrt ht.le]
  exact le_trans (le_of_eq (by field_simp)) hs

theorem comparison_bound (ht : 0 < t) (hZ : 0 < Z) (P L E : ℝ) :
    P*Z/(√Z/√t) + 34*(√Z/√t)*(L*t)*(P*E) = P*((1+34*L*E)*√Z)*√t := by
  have ht' : 0 < √t := by positivity
  have hz : 0 < √Z := by positivity
  rw [div_div_eq_mul_div,show P*Z*√t/√Z = P*(Z/√Z)*√t by ring,
    show Z/√Z = √Z by rw [div_eq_iff hz.ne',mul_self_sqrt hZ.le],
    show t = √t*√t from (mul_self_sqrt ht.le).symm]
  rw [sqrt_mul_self ht'.le]
  field_simp

theorem entryComparison_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hτ : 0 < τ) (ht : 0 < t) (ht' : t ≤ 1)
    (h₁ : ∀ x ∈ X, ∀ d, Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (h₂ : ∀ x ∈ X, ∀ d, Measurable[(crossingInfo 1 (entryPlane n x) 12).prod
      (inferInstance : MeasurableSpace (BoxGrid M → ℝ))] (Function.uncurry (g₂ x d)))
    (hk : 0 ≤ K) (hK₁ : ∀ x ∈ X, ∀ d w, (∑ i, g₁ x d w i^2) ≤ K)
    (hK₂ : ∀ x ∈ X, ∀ d w y, (∑ i, g₂ x d w y i^2) ≤ K)
    (hJ₁ : ∀ x ∈ X, ∀ d w m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ x d w i = 0)
    (hJ₂ : ∀ x ∈ X, ∀ d w y m i, i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₂ x d w y i = 0)
    (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hi : (∑ x ∈ X, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ arrayVolume n * Z)
    (he : (∑ x ∈ X, entryMarkChange μ U l f σ u n Γ sel g₁ g₂ x) ≤ arrayVolume n * E) :
    (∑ x ∈ X, |recordGap μ U l f σ u n Γ sel (comparisonTest τ t g₁ g₂) x|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√Z) * √t := by
  have hθ : 0 < √Z/√t := by positivity
  have hs' := comparison_tilt ht hZ _ hs
  have hh := Finset.sum_le_sum (s := X) fun x hx =>
    entryComparison_gap (x := x) (g₁ := g₁) (g₂ := g₂) (Γ := Γ) (u := u)
      hμ hU hl hf hσ ha hb hsel hτ ht.le ht' (h₁ x hx) (h₂ x hx) hk
      (hK₁ x hx) (hK₂ x hx) (hJ₁ x hx) (hJ₂ x hx) hθ hs'
  rw [Finset.sum_add_distrib,← Finset.sum_div,← Finset.mul_sum] at hh
  exact hh.trans ((add_le_add (div_le_div_of_nonneg_right hi hθ.le)
    (mul_le_mul_of_nonneg_left he (by positivity))).trans_eq (comparison_bound ht hZ _ _ _))

end FPP3
