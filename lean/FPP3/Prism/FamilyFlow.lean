module

public import FPP3.Prism.SteinFlowMean
public import FPP3.Prism.SteinFamily
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Interpolation with random observed slopes and a fresh remainder
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : Ω → (ι → ℝ) → ℝ} {S : Set ℝ}
    {U V : Ω → ι → ℝ} {u : ℝ} {J : Finset ι}
variable {m : Ω → ℝ} {Y : Ω → (ι → ℝ) → ℝ} {τ : ℝ}


theorem family_flow_mean_value (P : Measure Ω) [IsFiniteMeasure P]
    (hm : BoundedTest m) (hV : ∀ i, BoundedTest (fun w => V w i)) (hf : NormalFamily F) (hu : 0 < u) :
    ∃ t ∈ Ioo 0 u,
      (∫ w, m w * (∫ x, normalSteinFlow u u (V w) x * F w x ∂normalVector ι) ∂P) =
        u * (∫ w, m w * (∫ x, normalSteinSpeed u t (V w) x * F w x ∂normalVector ι) ∂P) := by
  let Q := P.prod (normalVector ι)
  let A := fun z : Ω × (ι → ℝ) => normalLinear (V z.1) z.2
  let R := fun z : Ω × (ι → ℝ) => ∑ i, V z.1 i^2
  let B := fun z : Ω × (ι → ℝ) => m z.1
  let N := Function.uncurry F
  have ha : TestMoments Q A := (normalFamily_linear hV).joint P
  have hr : BoundedTest R := (boundedTest_normSq hV).comp measurable_fst
  have hp (z) : 0 ≤ R z := linearNormSq_nonneg _
  have hb : TestMoments Q B := (hm.comp measurable_fst).moments _
  have hn : TestMoments Q N := hf.joint P
  obtain ⟨t,ht,he⟩ := steinFlow_mean_value ha hr hp hb hn hu
  have hi := ((hb.uniform _).mul ((uniform_stein_flow ha hr hp u).mul (hn.uniform _))).moments
    (right_mem_Icc.mpr hu.le)
  have hj := ((hb.uniform _).mul ((uniform_stein_speed ha hr hp u).mul (hn.uniform _))).moments
    (Ioo_subset_Icc_self ht)
  rw [integral_prod _ hi.integrable,integral_prod _ hj.integrable] at he
  simp only [B,integral_const_mul] at he
  exact ⟨t,ht,he⟩

end FPP3
