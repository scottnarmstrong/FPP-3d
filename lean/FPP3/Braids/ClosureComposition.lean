module

public import FPP3.Braids.UniformMinima
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Attained composition survives closure of the controlled family
-/

public section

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

theorem UniformWindows.split (h : UniformWindows A ρ C V) (ha : a < u) (hb : u < b)
    (B : ℝ) : ∃ H, ∀ X ∈ A, CompactSplit X (rationalStep a b (ha.trans hb))
      (rationalStep a u ha) (rationalStep u b hb) B H := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast ha.trans hb)
  obtain ⟨H,_,_,hm⟩ := h.minima a b B ht
  refine ⟨H,?_⟩
  intro X hX x y hx hy
  have hu := (h.composes hX a u b ha hb x y).1
  obtain ⟨w,hw,hw',hg,hh⟩ := hm X hX a b le_rfl (ha.trans hb) le_rfl le_rfl x y hx hy
  obtain ⟨_,_,hl,hr,hd⟩ := actionLe_split ha.le hb.le hh
  have h₁ := actionLe_link hl (left_mem_Icc.mpr ha.le) (right_mem_Icc.mpr ha.le) ha
  have h₂ := actionLe_link hr (left_mem_Icc.mpr hb.le) (right_mem_Icc.mpr hb.le) hb
  rw [hw] at h₁
  rw [hw'] at h₂
  exact ⟨hu,w u,hg u ⟨ha.le,hb.le⟩,le_antisymm (hu _) ((add_le_add h₁ h₂).trans hd)⟩

theorem UniformWindows.closure_composes (h : UniformWindows A ρ C V) (hX : X ∈ closure A) :
    RationalComposes X := by
  intro a u b ha hb x y
  obtain ⟨H,hH⟩ := h.split ha hb (max ‖x‖ ‖y‖)
  have he := closure_minimal (show A ⊆ {X | CompactSplit X (rationalStep a b (ha.trans hb))
      (rationalStep a u ha) (rationalStep u b hb) (max ‖x‖ ‖y‖) H} from fun _ hY => hH _ hY)
    (closed_compactSplit _ _ _ _ _) hX
  exact compactSplit_compose he (le_max_left _ _) (le_max_right _ _)

theorem UniformWindows.spatial (h : UniformWindows A ρ C V) (i : RationalStep)
    (B : ℝ) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ X ∈ A, HasSpatialModulus (X i) B η ε := by
  obtain ⟨η,hη,hh⟩ := h.modulus i.val.1 i.val.2 B (stepSize_pos i) hε
  refine ⟨η,hη,?_⟩
  intro X hX p q hp hq hpq
  rw [Prod.norm_def,max_le_iff] at hp hq
  rw [Prod.dist_eq,max_le_iff] at hpq
  have ht (v : ℝ) : |v-v| ≤ η := by rw [sub_self,abs_zero]; exact hη.le
  have he := hh X hX i.val.1 i.val.2 i.val.1 i.val.2 le_rfl le_rfl le_rfl
    le_rfl le_rfl le_rfl _ _ _ _ hq.1 hq.2 hp.1 hp.2 (ht _) (ht _)
    ((dist_comm _ _).trans_le hpq.1) ((dist_comm _ _).trans_le hpq.2)
  rw [rationalCost_apply _ i.property,rationalCost_apply _ i.property] at he
  exact he

end FPP3
