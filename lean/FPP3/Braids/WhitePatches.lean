module

public import FPP3.Braids.CountablePatchApprox
public import FPP3.Braids.SummableError
public import IsotropicVariance.Infra.WhiteNoiseProps.ProbabilityApprox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# White noise observations on disjoint smooth patches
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


theorem patch_independent (hW : IsWhiteNoise W P) (hd : Pairwise (Disjoint on fun i => tsupport ⇑(ψ i))) :
    iIndepFun (fun i ω => W ω (ψ i)) P := by
  let S := fun i => tsupport ⇑(ψ i)
  have he := iIndepFun_supported_evaluations hW S
    (fun _ _ hij => (hd hij).mono interior_subset interior_subset)
  exact he.comp (γ := fun _ => ℝ) (fun i X => X ⟨ψ i,subset_rfl⟩)
    (fun _ => measurable_pi_apply _)

theorem white_patch_vector (hW : IsWhiteNoise W P) (hd : Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)))
    (a : ℝ) :
    ∃ μ : Fin n → Measure ℝ, (∀ i, IsProbabilityMeasure (μ i)) ∧
      MeasurePreserving (fun ω i => a * W ω (ψ i)) P (Measure.pi μ) := by
  let : IsProbabilityMeasure P := isProbabilityMeasure hW
  have hm (i) : Measurable (fun ω => a * W ω (ψ i)) :=
    measurable_const.mul (measurable_eval hW (ψ i))
  refine ⟨fun i => P.map (fun ω => a * W ω (ψ i)),?_,Measurable.of_eval hm,?_⟩
  · exact fun i => (Measure.isProbabilityMeasure_map_iff (hm i).aemeasurable).mpr inferInstance
  · have hh : iIndepFun (fun i ω => a * W ω (ψ i)) P :=
      (patch_independent hW hd).comp (γ := fun _ => ℝ) (fun _ z => a*z)
        (fun _ => measurable_const.mul measurable_id)
    exact hh.map_fun_eq_pi_map (fun i => (hm i).aemeasurable)

theorem white_patch_convergence [FiniteDimensional ℝ E] [Countable J]
    (hW : IsWhiteNoise W P) (φ : J → 𝓓((⊤ : Opens E), ℝ)) :
    ∃ (N : ℕ → ℕ) (x : ∀ k, Fin (N k) → E) (ψ : ∀ k, Fin (N k) → 𝓓((⊤ : Opens E), ℝ)),
      (∀ k, Pairwise (Disjoint on fun i => tsupport ⇑(ψ k i))) ∧
      ∀ j, ∀ᵐ ω ∂P, Tendsto (fun k => W ω (patchTest (x k) (ψ k) (φ j)))
        atTop (𝓝 (W ω (φ j))) := by
  obtain ⟨N,x,ψ,hd,hs⟩ := countable_patch_approx φ
  refine ⟨N,x,ψ,hd,?_⟩
  intro j
  apply summable_square_error
  · exact fun k => ((memLp_eval hW _).sub (memLp_eval hW _)).integrable_sq
  · simp_rw [integral_sq_sub_eval hW]
    exact hs j

end FPP3
