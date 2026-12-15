module

public import FPP3.Prism.DriftProxy
public import FPP3.Prism.PairHardy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Estimate on a fixed set of coordinates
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
variable {F : ι → WhiteNoiseConfig (Pt 2) → ℝ} {L η : ℝ} {V : Finset ι}
    {H : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) → (ι → ℝ) → ℝ}

theorem sum_proxy_error [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A s : ℝ)
    (hq : UnitLikelihood q)
    (hF : ∀ i, Measurable (F i)) (hL : 0 ≤ L) (hb : ∀ i w, |F i w| ≤ L)
    (hH : Measurable (Function.uncurry H)) (hM : ∀ z x, |H z x| ≤ M) (V : Finset ι) :
    (∑ i ∈ V, ∫ z, bridgeLikelihood U C A s q z.1 * (normalFirst (H z) i-bridgeMark U C A s q (F i) z.1)^2 ∂μ.prod (normalVector ι)) =
      ∫ z, bridgeLikelihood U C A s q z.1 * slopeError V (H z) (fun i => bridgeMark U C A s q (F i) z.1) ∂μ.prod (normalVector ι) := by
  have hi (i : ι) : Measurable (fun z => normalFirst (H z) i) :=
    (measurable_pi_apply i).comp (measurable_parametric_first hH)
  have hj (i : ι) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : |normalFirst (H z) i| ≤ M * normalLength ι :=
    normalFirst_bounded_length hH.of_uncurry_left (hM z) i
  unfold slopeError
  simp only [Finset.mul_sum]
  exact (integral_finsetSum V fun i _ =>
    proxy_error_integrable U C A s hq (hF i) hL (hb i) (hi i) (hj i)).symm

theorem signed_slope_proxy [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hs : 0 < s) (hs' : s ≤ 1) (hq : UnitLikelihood q)
    (hF : ∀ i, Measurable (F i)) (hL : 0 ≤ L) (hb : ∀ i w, |F i w| ≤ L)
    (hH : Measurable (Function.uncurry H)) (hM : ∀ z x, |H z x| ≤ M)
    (hτ : τ ∈ Icc (0:ℝ) 1) (hη : 0 < η) (V : Finset ι) :
    -τ*√s*(∑ i ∈ V, ∫ z, bridgeLikelihood U C A s q z.1 * bridgeDrift U C A s q z.1 i * normalFirst (H z) i ∂μ.prod (normalVector ι)) ≤
      (∑ i ∈ V, √s*|driftPair μ U C A s q (F i) i|) + (1/η)*(s*meanDriftEnergy μ U C A s q V) +
      (η*τ^2)*(∫ z, bridgeLikelihood U C A s q z.1 * slopeError V (H z) (fun i => bridgeMark U C A s q (F i) z.1) ∂μ.prod (normalVector ι)) := by
  have hi (i : ι) : Measurable (fun z => normalFirst (H z) i) :=
    (measurable_pi_apply i).comp (measurable_parametric_first hH)
  have hj (i : ι) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : |normalFirst (H z) i| ≤ M * normalLength ι :=
    normalFirst_bounded_length hH.of_uncurry_left (hM z) i
  have hh := Finset.sum_le_sum (s := V) fun i _ =>
    signed_drift_proxy (μ := μ) hU C A hs hs' hq (hF i) hL (hb i)
      (hi i) (hj i) hτ hη i
  rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_add_distrib,
    ← Finset.mul_sum (a := 1/η),← Finset.mul_sum (a := s),← Finset.mul_sum (a := η*τ^2),
    scalar_drift_sum hU C A hs hs' hq,sum_proxy_error U C A s hq hF hL hb hH hM] at hh
  exact hh

end FPP3
