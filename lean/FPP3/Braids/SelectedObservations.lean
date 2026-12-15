module

public import FPP3.Braids.LocalHatCoupling
public import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting a matched observation by its common measurable label
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable {Ω₁ : Type*} [MeasurableSpace Ω₁] {P₁ : Measure Ω₁}
    {X : ℕ → Ω → Θ} {Y : ℕ → Ω₁ → Θ} {k : Ω → ℕ} {l : Ω₁ → ℕ} {s : Θ → ℕ}


theorem measurable_selected_panel (hk : Measurable k) (hx : ∀ i, Measurable (X i)) :
    Measurable (fun x => X (k x) x) := by
  have hm : Measurable (fun z : Ω × ℕ => X z.2 z.1) :=
    measurable_from_prod_countable_left hx
  exact hm.comp (measurable_id.prodMk hk)

theorem selected_probability (hk : Measurable k) (hx : ∀ i, Measurable (X i))
    (hs : Measurable s) (he : ∀ i x, s (X i x) = k x) {A : Set Θ} (ha : MeasurableSet A) :
    P.map (fun x => X (k x) x) A = ∑' i : ℕ, P.map (X i) (A ∩ s ⁻¹' {i}) := by
  let B (i : ℕ) := X i ⁻¹' (A ∩ s ⁻¹' {i})
  have hm (i : ℕ) : MeasurableSet (B i) := hx i (ha.inter (hs (measurableSet_singleton i)))
  have hb (i : ℕ) (x : Ω) : x ∈ B i ↔ X i x ∈ A ∧ k x = i := by
    simp only [B,mem_preimage,mem_inter_iff,mem_singleton_iff,he]
  have hd : Pairwise (Function.onFun Disjoint B) := by
    intro i j hij
    exact disjoint_left.mpr fun x hi hj => hij (((hb i x).mp hi).2.symm.trans ((hb j x).mp hj).2)
  have hu : (fun x => X (k x) x) ⁻¹' A = ⋃ i, B i := by
    ext x
    simp only [mem_preimage,mem_iUnion,hb]
    exact ⟨fun h => ⟨k x,h,rfl⟩,fun ⟨_,h,he'⟩ => he'.symm ▸ h⟩
  rw [Measure.map_apply (measurable_selected_panel hk hx) ha,hu,measure_iUnion hd hm]
  exact tsum_congr fun i => (Measure.map_apply (hx i)
    (ha.inter (hs (measurableSet_singleton i)))).symm

theorem selected_law (hk : Measurable k) (hl : Measurable l)
    (hx : ∀ i, Measurable (X i)) (hy : ∀ i, Measurable (Y i))
    (hs : Measurable s) (he : ∀ i x, s (X i x) = k x) (he' : ∀ i x, s (Y i x) = l x)
    (hm : ∀ i, P.map (X i) = P₁.map (Y i)) :
    P.map (fun x => X (k x) x) = P₁.map (fun y => Y (l y) y) := by
  ext A ha
  rw [selected_probability hk hx hs he ha,selected_probability hl hy hs he' ha]
  exact tsum_congr fun i => congrArg (fun μ : Measure Θ => μ (A ∩ s ⁻¹' {i})) (hm i)

end FPP3
