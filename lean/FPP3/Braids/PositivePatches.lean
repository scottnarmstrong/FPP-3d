module

public import FPP3.Braids.PatchObservation
public import FPP3.Braids.PositivePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive expansion for separated paired lists of white-noise tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J Ω : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
    [MeasurableSpace Ω] {P : Measure Ω} {W : Ω → WhiteNoiseConfig E}
    {n : ℕ} {ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)}
variable {ι : Type*} {F G : J → ι → 𝓓((⊤ : Opens E), ℝ)} {a : ℝ}


noncomputable def noiseObservations (W : Ω → WhiteNoiseConfig E) (a : ℝ)
    (F : J → ι → 𝓓((⊤ : Opens E), ℝ)) (j : J) (ω : Ω) (i : ι) : ℝ :=
  a * W ω (F j i)

noncomputable def patchObservations (W : Ω → WhiteNoiseConfig E) (a : ℝ)
    (x : Fin n → E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ))
    (F : J → ι → 𝓓((⊤ : Opens E), ℝ)) (j : J) (ω : Ω) (i : ι) : ℝ :=
  a * W ω (patchTest x ψ (F j i))

omit [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)] in
theorem noiseObservations_measurable (hW : IsWhiteNoise W P) (a : ℝ)
    (F : J → ι → 𝓓((⊤ : Opens E), ℝ)) (j : J) : Measurable (noiseObservations W a F j) := by
  apply Measurable.of_eval
  intro i
  exact measurable_const.mul (measurable_eval hW (F j i))

theorem positive_patches (hW : IsWhiteNoise W P) (a : ℝ)
    (x : Fin n → E) (hd : Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)))
    (hF : ∀ j i z, 0 ≤ F j i z) (hG : ∀ j i z, 0 ≤ G j i z)
    (hs : ∀ j i i' z, F j i z ≠ 0 → G j i' z = 0) :
    PositiveExpansion P (patchObservations W a x ψ F) (patchObservations W a x ψ G) := by
  obtain ⟨μ,hμ,hV⟩ := white_patch_vector hW hd a
  refine ⟨Fin n,inferInstance,μ,hμ,_,fun j => patchObservation x (F j),
    fun j => patchObservation x (G j),hV,fun j => patchObservation_measurable _ _,
    fun j => patchObservation_measurable _ _,fun j => patchObservation_monotone x (hF j),
    fun j => patchObservation_monotone x (hG j),
    fun j => patchObservation_separate x (hs j),?_,?_⟩
  · intro j
    funext ω i
    exact (patchObservation_eval x ψ (F j) a (W ω) i).symm
  · intro j
    funext ω i
    exact (patchObservation_eval x ψ (G j) a (W ω) i).symm

end FPP3
