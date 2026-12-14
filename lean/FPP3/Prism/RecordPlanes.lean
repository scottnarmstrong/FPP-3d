module

public import FPP3.Prism.Rotation
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Linarith

/-!
# Typical records across the observation planes

The rotation cutoff U and the price cutoff D are kept separate. The
number of positions grows with U, whereas D must absorb that factor
in the sum of the exceptional probabilities over positions.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

noncomputable def rotationRadius (a b c n U : ℝ) : ℝ := 8 * turnFactor a b c * √(n * U)

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b c n A W ε p q u v α U D : ℝ}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {s : WhiteNoiseConfig (Pt 2) → ℕ}
  {F : Set (WhiteNoiseConfig (Pt 2))} {J : Finset ℕ} {M : ℕ}

theorem records_across_planes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c)
    (hn : 0 < n) (hu : 0 < u) (hv : 0 ≤ v) (hα : 0 < α) (hD : 0 < D)
    (hU : 1 ≤ U) (hu' : U ≤ turnSlope a b ^ 2 * n) (hW : W ≤ U)
    (hε : 0 ≤ ε) (he : ε ≤ U) (hM : (b * n + ε) / a ≤ u * M)
    (hJ : ∀ i ∈ J, n / 3 ≤ A + i ∧ A + i ≤ n / 2 ∧ 2 ≤ A + i)
    (hm : Measurable s) (hxy : ∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁)
    (hnear : ∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν)))
    (hF : MeasurableSet F) (hal : ∀ ν ∈ F, Aligned (Γ (s ν)) W c (a / (8 * b)))
    (hp : 0 ≤ p)
    (hvar : variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤
      p ^ 2 * D ^ 2)
    (hvar' : variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤
      q ^ 2 * U ^ 2) (N : ℕ) :
    let m := positionCount u (rotationRadius a b c n U)
    ∃ (E : ℕ → Set (WhiteNoiseConfig (Pt 2))) (R : ℕ → Finset (CrossingRecord M N)),
      (∀ i ∈ J, MeasurableSet (E i) ∧ E i ⊆ F ∧
        (R i).card ≤ m * priceCount b W c u ε D ∧
        (∀ ν ∈ E i, recordCode M N u (A + i) (convolutionDensity f σ ν) (Γ (s ν)) ∈ R i) ∧
        cappedPosition μ (fun ν => crossingCode M u (A + i) (Γ (s ν))) (E i) (A + i) v α) ∧
      (∑ i ∈ J, μ.real (E i)ᶜ) ≤
        J.card * (μ.real Fᶜ + p ^ 2 + (8 * q ^ 2 + m * (2 * (α * p)))) +
        (∑ i ∈ J, positionEnergy μ (fun ν => crossingCode M u (A + i) (Γ (s ν))) (A + i) v)
          / α := by
  intro m
  have hM' : (b * ‖n • (e₁ : Pt 2)‖ + ε) / a ≤ u * M := by
    simpa [norm_smul, norm_e₁, Real.norm_eq_abs, abs_of_pos hn] using hM
  have ht (i) (hi : i ∈ J) : A + i + 2 ≤ Pt.lon (n • (e₁ : Pt 2)) := by
    rw [Pt.lon_smul, Pt.lon_e₁, mul_one]
    linarith only [(hJ i hi).2.1, (hJ i hi).2.2]
  let H := rotationRadius a b c n U
  have h := fun i hi => likely_crossing_record hμ hs hσ ha hb hc hu hε hM' hm hxy
    (hJ i hi).2.2 (ht i hi) hv hnear hF hal hp hα hD hvar H N
  choose! E R hE hEF hR hmem hcap hprob using h
  refine ⟨E, R, fun i hi => ⟨hE i hi, hEF i hi, hR i hi, hmem i hi, hcap i hi⟩, ?_⟩
  rw [Finset.sum_div, ← nsmul_eq_mul, ← Finset.sum_const, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun i hi => (hprob i hi).trans ?_
  have hrot := crossing_rotation hμ hrad hs hσ ha hb hc hn (hJ i hi).1 (hJ i hi).2.1
    (hJ i hi).2.2 hU hu' hW hε he hxy hnear hal hvar'
  rw [add_right_comm _ (_ / α)]
  exact add_le_add (add_le_add le_rfl (add_le_add hrot le_rfl)) le_rfl

end FPP3
