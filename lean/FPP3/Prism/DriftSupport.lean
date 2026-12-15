module

public import FPP3.Prism.PriceDriftPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Only the newly revealed cells contribute to a cut derivative
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}

theorem normalFirst_depends {F : (ι → ℝ) → ℝ} {S : Set ι} {i : ι}
    (hf : Measurable F) (hd : DependsOn F S) (hi : i ∉ S) :
    normalFirst F i = 0 := by
  have he (z : (ι → ℝ) × (ι → ℝ)) : F (gaussianSplice S z.1 z.2) = F z.1 :=
    hd (fun j hj => gaussianSplice_left hj z.1 z.2)
  have hh := preserving_integral_real (gaussianSplice_preserving S)
    (hf.mul (measurable_pi_apply i))
  simp only [Function.uncurry,Pi.mul_apply,he,gaussianSplice_right hi,normalPairLaw] at hh
  rw [integral_prod_mul (f := F) (g := fun y : ι → ℝ => y i),normal_coordinate_zero,mul_zero] at hh
  exact hh.symm

theorem finePrice_outside (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10) (h : B ≤ A) (p s Q δ W c u : ℝ)
    (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)))
    {i : ι} (hi : i ∉ (ageStrip C t (-10) (t-B))) :
    normalFirst (finePrice U C A B p s f σ Q δ W c u t d z) i = 0 := by
  have he : Measurable (Function.uncurry (finePrice U C A B p s f σ Q δ W c u t d)) :=
    measurable_product_extension (sup_le_sup (MeasurableSpace.comap_mono (crossingInfo_le 1 t 12)) le_rfl)
      (regional_finePrice hf hσ ha hb hu hA B p s Q δ W c u d)
  refine normalFirst_depends he.of_uncurry_left
    (windowPrice_dependsOn h (S := ↑(ageStrip C t (-10) (t-B))) ?_ _ _ _ _ _ _ _ _ _ _ _ _) hi
  intro i hi hj
  exact mem_ageStrip.mpr ⟨by linarith only [hj,hA],by linarith only [hi]⟩

theorem quartic_price_rate_strip (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hB : B ≤ t+10)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hq : UnitLikelihood q) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (r W c u : ℝ) (d : CrossingRecord N J) :
    correlationRate μ (terminalLikelihood U C (t+10) p q) (profileValue U C (t+10) B p r f σ Q δ W c u t d) (1-τ^4) =
      (√(τ^4*p)/√(p*r)) * (∑ i ∈ (ageStrip C t (-10) (t-B)), priceDriftPair μ U C (t+10) B p (τ^4*p) q f σ Q δ W c u t d i) / τ^4 := by
  rw [quartic_price_rate hμ hf hσ ha hb hu (le_refl (t+10)) hU hp hp' hτ hq hQ hδ hδ' B r W c u d]
  have he : (∑ i ∈ (ageStrip C t (-10) (t-B)), priceDriftPair μ U C (t+10) B p (τ^4*p) q f σ Q δ W c u t d i) =
      ∑ i, priceDriftPair μ U C (t+10) B p (τ^4*p) q f σ Q δ W c u t d i := by
    refine Finset.sum_subset (Finset.subset_univ _) fun i _ hi => ?_
    unfold priceDriftPair
    simp_rw [finePrice_outside hf hσ ha hb hu (le_refl (t+10)) hB p (τ^4*p) Q δ W c u d
      (i := i) (hi := hi),mul_zero,integral_zero]
  rw [he]

end FPP3
