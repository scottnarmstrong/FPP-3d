module

public import FPP3.Prism.DriftBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform bound on the derivative charges at one plane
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

theorem prefixCharge_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hW' : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
(hK : 20 ≤ scaleCount n) (hη : 0 < η) (hθ : 0 < θ) (hm : m ≤ youngLevel n) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixCharge μ U l f σ u n Γ sel G t ρ β η θ m j k) ≤
      ((m:ℝ)+1)^2 * driftBudget (stripEnergy f a b c D 1) η θ (scaleCount n)
        (recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi : 0 ≤ recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ) :=
    recordInformation_nonneg (crossingInfo_le 1 t 12)
      (recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _)
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 1)
  have hp := prefixProxy_sum (u := u) hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel hρ hρ' hJ hβ hβ' hW' hm
  have hd := prefixEnergy_sum (u := u) (t := t) (Γ := Γ) hμ hU hf hσ.continuous ha hb hsel hρ hρ' hJ hβ' m
  have hw := prefixInformation_sum (u := u) (t := t) (Γ := Γ) hμ hU hf hσ.continuous ha hb hsel hρ hρ' hJ hK m
  refine le_trans ?_ (driftBudget_bound (Nat.cast_nonneg (scaleCount n)) hi hE hη θ m)
  unfold prefixCharge
  simp only [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.sum_div]
  exact add_le_add (add_le_add (mul_le_mul_of_nonneg_left hp (by norm_num))
      (mul_le_mul_of_nonneg_left hd (by positivity)))
    (div_le_div_of_nonneg_right (div_le_div_of_nonneg_right hw hθ.le) (by norm_num))

theorem driftCharge_plane (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hW' : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
(hK : 20 ≤ scaleCount n) (hη : 0 < η) (hθ : 0 < θ) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), driftCharge μ U l f σ u n Γ sel G t ρ β η θ j k) ≤
      960 * driftBudget (stripEnergy f a b c D 1) η θ (scaleCount n)
        (recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi : 0 ≤ recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ) :=
    recordInformation_nonneg (crossingInfo_le 1 t 12)
      (recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _)
  refine le_trans ?_ (age_quadratic_sum (youngLevel n+1)
    (F := fun m => ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixCharge μ U l f σ u n Γ sel G t ρ β η θ m j k)
    (driftBudget_nonneg hη hθ hi _ _)
    (fun m hm => prefixCharge_sum hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel hρ hρ' hJ hβ hβ' hW' hK hη hθ (Nat.le_of_lt_succ hm)))
  unfold driftCharge
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm (s := Finset.range (youngLevel n+1))]
  exact le_of_eq (Finset.sum_congr rfl fun _ _ => Finset.sum_comm)

end FPP3
