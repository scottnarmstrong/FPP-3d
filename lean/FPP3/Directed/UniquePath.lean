module

public import FPP3.Directed.OptimalSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# One event for every split of the geodesic between fixed endpoints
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

variable {γ η : C(ℝ,BraidSpace)}

theorem real_split_of_rational (hc : CostComposes (realCost X)) (hg : HasRealGeodesics X)
    (hr : ∀ l : ℚ, a < l → (l:ℝ) < b → ∀ w,
      OptimalSplit X a l b (γ a) w (γ b) → w = γ l)
    (hat : a < t) (htb : t < b)
    (hz : OptimalSplit X a t b (γ a) z (γ b)) : z = γ t := by
  obtain ⟨η,_,_,ha,ht,_,he⟩ := hg a t hat (γ a) z
  obtain ⟨l,m,hh,_,hm⟩ := interior_times hat
  have heq (j) : η (m j) = γ (m j) := by
    have hu := (hh j).2.2
    have hl := (hh j).1.trans (show (l j:ℝ)<m j by exact_mod_cast (hh j).2.1)
    have hη : OptimalSplit X a (m j) t (γ a) (η (m j)) z := by
      have hh' := he _ _ _ le_rfl hl hu le_rfl
      rwa [ha,ht] at hh'
    exact hr _ hl (hu.trans htb) _ (hη.append hz hc hl hu htb)
  rw [← ht]
  exact tendsto_nhds_unique ((η.continuous.tendsto t).comp hm)
    (((γ.continuous.tendsto t).comp hm).congr fun j => (heq j).symm)

/-- Fix the endpoints before sampling the field. The event then works for
all subintervals of the geodesic, even those chosen after seeing it. -/
theorem DirectedLaw.unique_contacts (h : DirectedLaw ν) (a b : ℝ) (x y : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField), ∀ γ : C(ℝ,BraidSpace),
      γ a = x → γ b = y → RealGeodesic X a b γ → UniqueOnPath X a b γ := by
  have hr (q : ℚ) (ha : a < q) (hb : (q:ℝ) < b) := h.unique_split ha hb x y
  filter_upwards [h.regular,ae_all_iff.mpr (fun q => ae_all_iff.mpr fun ha =>
    ae_all_iff.mpr (hr q ha))] with X hX hu
  intro γ hx hy hγ s t u has hst htu hub z hz
  have he := hz.extend hX.1 hγ has hst htu hub
  refine real_split_of_rational hX.1 hX.2.2 ?_ (has.trans_lt hst) (htu.trans_le hub) he
  intro l ha hb w hw
  have h₀ := hγ a l b le_rfl ha hb le_rfl
  unfold OptimalSplit at hw
  rw [hx,hy] at hw h₀
  exact (hu l ha hb).unique hw h₀

theorem UniqueOnPath.agreement (h : UniqueOnPath X a b γ)
    (hs : a ≤ s) (hu : u ≤ b) (hη : RealGeodesic X s u η)
    (h₁ : η s = γ s) (h₂ : η u = γ u) : EqOn η γ (Icc s u) := by
  intro t ht
  rcases ht.1.eq_or_lt with rfl|hst
  · exact h₁
  rcases ht.2.eq_or_lt with rfl|htu
  · exact h₂
  apply h _ _ _ hs hst htu hu
  have hh := hη s t u le_rfl hst htu le_rfl
  rwa [h₁,h₂] at hh

end FPP3
