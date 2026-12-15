module

public import FPP3.Prism.UniformTest
public import FPP3.Prism.NormalParts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Differentiation under a uniform moment envelope
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {S : Set ℝ} {F G : ℝ → Ω → ℝ}


theorem UniformTest.deriv (hf : UniformTest P S F) (hg : UniformTest P S G)
    (ht : S ∈ 𝓝 t) (hd : ∀ s ∈ S, ∀ x, HasDerivAt (fun r => F r x) (G s x) s) :
    HasDerivAt (fun r => ∫ x, F r x ∂P) (∫ x, G t x ∂P) t := by
  obtain ⟨H,hh,hb⟩ := hg.2
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := P) (F := F) (F' := G) (x₀ := t) ht
    (Eventually.of_forall fun s => (hf.1 s).aestronglyMeasurable)
    (hf.moments (mem_of_mem_nhds ht)).integrable (hg.1 t).aestronglyMeasurable
    (ae_of_all _ fun x s hs => by rw [Real.norm_eq_abs]; exact hb s hs x)
    hh.integrable (ae_of_all _ fun x s hs => hd s hs x)).2

theorem UniformTest.continuousOn (hf : UniformTest P S F)
    (hc : ∀ x, ContinuousOn (fun t => F t x) S) :
    ContinuousOn (fun t => ∫ x, F t x ∂P) S := by
  obtain ⟨H,hh,hb⟩ := hf.2
  intro t ht
  exact tendsto_integral_filter_of_dominated_convergence H
    (Eventually.of_forall fun s => (hf.1 s).aestronglyMeasurable)
    (eventually_mem_nhdsWithin.mono fun s hs =>
      ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hb s hs x)
    hh.integrable (ae_of_all _ fun x => hc x t ht)

end FPP3
