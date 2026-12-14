module

public import FPP3.Prism.BridgeComposition
public import FPP3.Prism.InformationChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Record weights seen from a noisy observation

The terminal likelihood q is evaluated on the reconstructed medium
before averaging over the independent innovation. This defines the
likelihood of the normalized noisy observation without choosing a
regular conditional law.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}

noncomputable def terminalLikelihood (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (y : ι → ℝ) : ℝ :=
  q (bridgeNoise U C A p w y)

noncomputable def bridgeLikelihood (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) : ℝ :=
  ∫ y, terminalLikelihood U C A p q w y ∂normalVector ι

theorem terminalLikelihood_unit (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) :
    UnitLikelihood (terminalLikelihood U C A p q w) :=
  likelihood_preserving ((measurable_bridgeNoise U C A p).comp
    (measurable_prodMk_left (x := w))) hq

theorem bridgeLikelihood_unit (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) :
    UnitLikelihood (bridgeLikelihood U C A p q) :=
  projected_likelihood (normalVector ι)
    (likelihood_preserving (measurable_bridgeNoise U C A p) hq)

theorem bridgeLikelihood_zero (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A : ℝ)
    (q : WhiteNoiseConfig (Pt 2) → ℝ) :
    bridgeLikelihood U C A 0 q = q := by
  funext w
  simp [bridgeLikelihood,terminalLikelihood,bridgeNoise_zero]

theorem bridgeLikelihood_mass (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) :
    (∫ w, bridgeLikelihood U C A p q w ∂μ) = ∫ w, q w ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he := bridgeNoise_preserving hμ hU C A hp hp'
  have hi := likelihood_integrable (P := μ.prod (normalVector ι))
    (likelihood_preserving he.measurable hq)
  have hh := preserving_integral_real he hq.1
  simp only [Function.comp_def] at hi
  rw [integral_prod _ hi] at hh
  exact hh

theorem bridgeLikelihood_tower (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 ≤ s) (hs' : s < 1) (hq : UnitLikelihood q) :
    bridgeLikelihood U C A (bridgeStep p s) (bridgeLikelihood U C A s q) =
      bridgeLikelihood U C A p q := by
  funext w
  let a := √(p-s) / √p
  let b := √s / √p
  have ha : √p * a = √(p-s) := mul_div_cancel₀ _ (by positivity)
  have hb : √p * b = √s := mul_div_cancel₀ _ (by positivity)
  have hm := mixNormals_preserving ι (innovation_factors hp h hs ha hb)
  have ht := terminalLikelihood_unit U C A p hq w
  have hi := likelihood_integrable (P := (normalVector ι).prod (normalVector ι))
    (likelihood_preserving hm.measurable ht)
  have hh := preserving_integral_real hm ht.1
  simp only [Function.comp_def] at hi
  rw [normalPairLaw,integral_prod _ hi] at hh
  unfold bridgeLikelihood terminalLikelihood
  simp_rw [bridgeNoise_comp hU C A hs' ha hb]
  exact hh

theorem halfBridge_likelihood (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) :
    bridgeLikelihood U C A (halfBridge p) (bridgeLikelihood U C A (p/2) q) =
      bridgeLikelihood U C A p q := by
  rcases hp.eq_or_lt with hh | hh
  · rw [← hh]
    simp [halfBridge,bridgeStep,bridgeLikelihood_zero]
  exact bridgeLikelihood_tower hU C A hh (by linarith) (by linarith) (by linarith) hq

end FPP3
