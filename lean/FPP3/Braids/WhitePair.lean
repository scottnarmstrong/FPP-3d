module

public import FPP3.Braids.PositivePatches
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The paired inequality for local monotone white-noise events
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J Ω : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
    [MeasurableSpace Ω] {P : Measure Ω} {W : Ω → WhiteNoiseConfig E}
    {n : ℕ} {ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)}
variable {ι : Type*} {F G : J → ι → 𝓓((⊤ : Opens E), ℝ)} {a : ℝ}


omit [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] [MeasureSpace E] in
theorem patch_observations_limit [Countable ι] {N : ℕ → ℕ}
    {x : ∀ k, Fin (N k) → E} {ψ : ∀ k, Fin (N k) → 𝓓((⊤ : Opens E), ℝ)}
    (a : ℝ) (j : J) (h : (∀ i, ∀ᵐ ω ∂P, Tendsto (fun k => W ω (patchTest (x k) (ψ k) (F j i)))
      atTop (𝓝 (W ω (F j i))))) :
    ∀ᵐ ω ∂P, Tendsto (fun k => patchObservations W a (x k) (ψ k) F j ω)
      atTop (𝓝 (noiseObservations W a F j ω)) := by
  filter_upwards [ae_all_iff.mpr h] with ω hω
  exact tendsto_pi_nhds.mpr fun i => (hω i).const_mul a

variable [Countable J] [Countable ι] [FiniteDimensional ℝ E]

theorem white_positive_limit (hW : IsWhiteNoise W P) (a : ℝ)
    (hF : ∀ j i z, 0 ≤ F j i z) (hG : ∀ j i z, 0 ≤ G j i z)
    (hs : ∀ j i i' z, F j i z ≠ 0 → G j i' z = 0) :
    PositiveLimit P (noiseObservations W a F) (noiseObservations W a G) := by
  let φ : (J × ι) ⊕ (J × ι) → 𝓓((⊤ : Opens E), ℝ) :=
    Sum.elim (Function.uncurry F) (Function.uncurry G)
  obtain ⟨N,x,ψ,hd,ht⟩ := white_patch_convergence hW φ
  refine ⟨fun k => patchObservations W a (x k) (ψ k) F,
    fun k => patchObservations W a (x k) (ψ k) G,
    fun k => positive_patches hW a (x k) (hd k) hF hG hs,?_,?_⟩
  · exact fun j => patch_observations_limit a j (fun i => ht (.inl (j,i)))
  · exact fun j => patch_observations_limit a j (fun i => ht (.inr (j,i)))

theorem white_pair [StandardBorelSpace Ω] (hW : IsWhiteNoise W P) (a : ℝ)
    (hF : ∀ j i z, 0 ≤ F j i z) (hG : ∀ j i z, 0 ≤ G j i z)
    (hs : ∀ j i i' z, F j i z ≠ 0 → G j i' z = 0)
    {A B : J → Set Ω}
    (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j))
    (ha : ∀ j, LowerObservation (noiseObservations W a F j) (A j))
    (hb : ∀ j, LowerObservation (noiseObservations W a G j) (B j)) :
    P.real (commonEvent A B) ≤ (P.prod P).real (pairedEvent A B) := by
  let : IsProbabilityMeasure P := isProbabilityMeasure hW
  exact countable_pair (noiseObservations_measurable hW a F) (noiseObservations_measurable hW a G)
    hA hB ha hb (white_positive_limit hW a hF hG hs)

end FPP3
