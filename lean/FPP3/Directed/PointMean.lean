module

public import FPP3.Directed.OriginControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Point means and an independence bound for two adjacent slabs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

theorem DirectedLaw.point_mean (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hs : s < t) (x y : BraidSpace) :
    Integrable (pointNoise hs x y) (ν : Measure RealField) ∧
    (∫ X, pointNoise hs x y X ∂(ν : Measure RealField)) = fieldBias ν (sub_pos.mpr hs) := by
  have hh := h.one_point hs x y
  exact ⟨hh.integrable_iff.mpr (hp.origin_integrable _),hh.integral_eq⟩

theorem DirectedLaw.next_mean (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (s : ℝ) (ht : 0 < t) :
    Integrable (pointNoise (lt_add_of_pos_right s ht) 0 0) (ν : Measure RealField) ∧
    (∫ X, pointNoise (lt_add_of_pos_right s ht) 0 0 X ∂(ν : Measure RealField)) =
      fieldBias ν ht := by
  obtain ⟨hi,he⟩ := h.point_mean hp (lt_add_of_pos_right s ht) 0 0
  refine ⟨hi,he.trans ?_⟩
  congr 1
  exact add_sub_cancel_left s t

theorem DirectedLaw.point_difference (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hs : s < t) (x y : BraidSpace) :
    Integrable (pointNoise hs 0 0 - pointNoise hs x y) (ν : Measure RealField) ∧
    (∫ X, (pointNoise hs 0 0 - pointNoise hs x y) X ∂(ν : Measure RealField)) = 0 := by
  obtain ⟨h₁,e₁⟩ := h.point_mean hp hs 0 0
  obtain ⟨h₂,e₂⟩ := h.point_mean hp hs x y
  refine ⟨h₁.sub h₂,?_⟩
  simp only [Pi.sub_apply,integral_sub h₁ h₂,e₁,e₂,sub_self]

theorem independent_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G : Ω → ℝ} (hi : IndepFun F G P) (hf : Measurable F)
    (hg : Measurable G) (hG : Integrable G P) (h0 : (∫ ω, G ω ∂P) = 0)
    (hh : ∀ᵐ ω ∂P, F ω + G ω ≤ R) : ∀ᵐ ω ∂P, F ω ≤ R := by
  let : IsProbabilityMeasure (P.map G) :=
    (Measure.isProbabilityMeasure_map_iff hg.aemeasurable).mpr inferInstance
  have hm : Integrable id (P.map G) :=
    (integrable_map_measure measurable_id.aestronglyMeasurable hg.aemeasurable).mpr hG
  have he : (∫ y, y ∂P.map G) = 0 :=
    (integral_map hg.aemeasurable measurable_id.aestronglyMeasurable).trans h0
  have hp : ∀ᵐ z ∂(P.map F).prod (P.map G), z.1 + z.2 ≤ R := by
    rw [← hi.map_prod_eq_prod_map_map hf.aemeasurable hg.aemeasurable]
    exact (ae_map_iff (hf.prodMk hg).aemeasurable
      (measurableSet_le (measurable_fst.add measurable_snd) measurable_const)).mpr hh
  refine ae_of_ae_map (μ := P) (p := fun x => x ≤ R) hf.aemeasurable ?_
  filter_upwards [Measure.ae_ae_of_ae_prod hp] with x hx
  have h₁ : ∀ᵐ y ∂P.map G, y ≤ R - x :=
    hx.mono fun y hy => le_sub_iff_add_le'.mpr hy
  have h₂ := integral_mono_ae hm (integrable_const _) h₁
  rw [show (∫ y, id y ∂P.map G) = 0 from he,integral_const,
    probReal_univ,one_smul,sub_nonneg] at h₂
  exact h₂

end FPP3
