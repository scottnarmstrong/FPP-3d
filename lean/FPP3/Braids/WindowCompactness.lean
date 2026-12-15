module

public import FPP3.Braids.ClosureComposition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact sets of regular fields
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

theorem UniformWindows.origin (h : UniformWindows A ρ C V) (i : RationalStep) :
    ∃ K : ℝ, ∀ X ∈ A, |X i 0| ≤ K := by
  obtain ⟨K,_,hk⟩ := h.envelope i.val.1 i.val.2
  refine ⟨K,?_⟩
  intro X hX
  have he := hk _ hX _ _ le_rfl i.property le_rfl 0 0
  rw [rationalError,rationalCost_apply _ i.property] at he
  simp only [kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,
    norm_zero,add_zero,mul_one] at he
  exact he

theorem UniformWindows.compact_projection (h : UniformWindows A ρ C V) (i : RationalStep) :
    ∃ K : Set BraidSlice, IsCompact K ∧ ∀ X ∈ A, X i ∈ K := by
  obtain ⟨B,hB⟩ := h.origin i
  choose η hη hh using (fun n : ℕ =>
    h.spatial i ((n:ℝ)+1) (show 0 < 1/((n:ℝ)+1) by positivity))
  exact ⟨_,sliceFamily_compact B hη,fun _ hX =>
    subset_closure ⟨hB _ hX,fun n => hh n _ hX⟩⟩

theorem UniformWindows.compact (h : UniformWindows A ρ C V) :
    IsCompact (closure A) := by
  choose K hK hh using h.compact_projection
  have hc : IsCompact (Set.pi univ K) := isCompact_univ_pi hK
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal
    (fun _ hx i _ => hh i _ hx) hc.isClosed)

theorem rationalInterpolation_closed (o : ℚ) (ρ C v : ℝ) :
    IsClosed {X | RationalInterpolation X o ρ C v} := by
  unfold RationalInterpolation
  refine closed_all fun _ => closed_all fun _ => closed_all fun a => closed_all fun b =>
    closed_all fun _ => closed_all fun hab => closed_all fun _ => closed_all fun _ =>
    closed_all fun x => closed_all fun y => closed_all fun _ => closed_all fun _ => ?_
  exact isClosed_le ((rationalCost_continuous hab x y).sub continuous_const).abs continuous_const

theorem UniformWindows.regular_closure (h : UniformWindows A ρ C V) (hX : X ∈ closure A) :
    RegularField X := by
  have hm (o : ℚ) : RationalInterpolation X o ρ C (V o) :=
    closure_minimal (fun _ hx => h.unit hx o) (rationalInterpolation_closed o ρ C (V o)) hX
  have hc := h.closure_composes hX
  refine ⟨hc,global_envelope hc (fun o => ?_),
    global_small_correction (fun o => (hm o).small h.1)⟩
  have hh := interpolationFactor_nonneg h.1 h.2.1.le
  have he := h.2.2.1 o
  exact ⟨_,by positivity,rational_linear_envelope h.1 h.2.1.le he (hm o)⟩

end FPP3
