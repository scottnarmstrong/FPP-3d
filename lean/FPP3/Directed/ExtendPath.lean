module

public import FPP3.Directed.RealEnvelope
public import FPP3.Braids.PathModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Continuous extension of rational paths with a square-root modulus
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

def unitClip (r : ℚ) : ℚ := max 0 (min r 1)

theorem unitClip_mem (r : ℚ) : unitClip r ∈ Icc (0:ℚ) 1 :=
  ⟨le_max_left _ _,max_le zero_le_one (min_le_right _ _)⟩

theorem unitClip_eq (h : l ∈ Icc (0:ℚ) 1) : unitClip l = l := by
  rw [unitClip,min_eq_left h.2,max_eq_right h.1]

theorem unitClip_gap (h : l ≤ m) : unitClip l ≤ unitClip m ∧
    (unitClip m:ℝ) - unitClip l ≤ (m:ℝ) - l := by
  refine ⟨max_le_max le_rfl (min_le_min h le_rfl),?_⟩
  have he : unitClip m - unitClip l ≤ m-l := by
    simp only [unitClip,max_def,min_def]
    split_ifs <;> linarith
  exact_mod_cast he

theorem extend_path (w : ℚ → BraidSpace) (hK : 0 ≤ K)
    (h : ∀ l ∈ Icc (0:ℚ) 1, ∀ m ∈ Icc (0:ℚ) 1, l ≤ m →
      dist (w l) (w m) ≤ K * √((m:ℝ)-l)) :
    ∃ γ : C(ℝ,BraidSpace), ∀ r ∈ Icc (0:ℚ) 1, γ r = w r := by
  let f := w ∘ unitClip
  have hb (l m : ℚ) (hl : l ≤ m) :
      dist (f l) (f m) ≤ K*√(dist l m) := by
    obtain ⟨hm,hg⟩ := unitClip_gap hl
    have hh := h _ (unitClip_mem l) _ (unitClip_mem m) hm
    rw [dist_comm l m,Rat.dist_eq,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hl))]
    exact hh.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hg) hK)
  have hc : UniformContinuous f := by
    refine Metric.uniformContinuous_iff.mpr ?_
    intro ε hε
    have ht : Continuous (fun x : ℝ => K * √x) := continuous_const.mul continuous_sqrt
    obtain ⟨δ,hδ,hd⟩ := Metric.continuousAt_iff.mp (ht.continuousAt (x := 0)) ε hε
    refine ⟨δ,hδ,?_⟩
    intro l m hlm
    have he := hd (x := dist l m) (by rwa [dist_zero_right,Real.norm_of_nonneg dist_nonneg])
    rw [sqrt_zero,mul_zero,dist_zero_right,Real.norm_of_nonneg (by positivity)] at he
    rcases le_total l m with hl | hm
    · exact (hb l m hl).trans_lt he
    rw [dist_comm] at he ⊢
    exact (hb m l hm).trans_lt he
  let e := Rat.isUniformEmbedding_coe_real.isUniformInducing
  let i := e.isDenseInducing Rat.denseRange_cast
  refine ⟨⟨i.extend f,(uniformContinuous_uniformly_extend e Rat.denseRange_cast hc).continuous⟩,?_⟩
  intro r hr
  change i.extend f (r:ℝ) = w r
  rw [i.extend_eq hc.continuous]
  exact congrArg w (unitClip_eq hr)

end FPP3
