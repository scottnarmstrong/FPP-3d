module

public import FPP3.Braids.SignedObstruction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Forward and reverse coercivity from path envelopes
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
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}


noncomputable def arrivalField (ℓ : ℝ) (p : BraidSpace) (X : RationalField) : RationalField :=
  fun i => ⟨fun z => X i (z.2,z.1) + startPenalty ℓ p z.2,
    ((X i).continuous.comp continuous_swap).add
      ((startPenalty_continuous ℓ p).comp continuous_snd)⟩

theorem GlobalEnvelope.both_coercive (hX : GlobalEnvelope X) (i : RationalStep) (B c : ℝ) :
    ∃ S : Set BraidSpace, IsCompact S ∧ ∀ x y, ‖x‖ ≤ B →
      X i (x,y) ≤ c ∨ X i (y,x) ≤ c → y ∈ S := by
  obtain ⟨⟨a,b⟩,hab⟩ := i
  change a < b at hab
  obtain ⟨K,hK,hl⟩ := hX a b
  let T := (b:ℝ) - a
  let v := K + 1
  have ht : 0 < T := sub_pos.mpr (by exact_mod_cast hab)
  have hv : 0 ≤ v := by unfold v; positivity
  refine ⟨closedBall 0 (c+(v+K)*B+K+T*v^2/2),isCompact_closedBall _ _,?_⟩
  intro x y hx hy
  rw [mem_closedBall,dist_zero_right]
  have hh (x y : BraidSpace) := (abs_le.mp (hl a b le_rfl hab le_rfl x y)).1
  simp only [rationalError,rationalCost_apply _ hab] at hh
  have hd := mul_le_mul_of_nonneg_left (norm_sub_norm_le y x) hv
  rw [← dist_eq_norm] at hd
  have he := mul_le_mul_of_nonneg_left hx (add_nonneg hv hK)
  change X (rationalStep a b hab) (x,y) ≤ c ∨ X (rationalStep a b hab) (y,x) ≤ c at hy
  rcases hy with hh'|hh'
  · rw [dist_comm] at hd
    have hu := kinetic_potential ht x y v
    unfold T v at *
    linarith only [hh',hh x y,hd,he,hu]
  have hu := kinetic_potential ht y x v
  unfold T v at *
  linarith only [hh',hh y x,hd,he,hu]

theorem GlobalEnvelope.coercive (hX : GlobalEnvelope X) : RationalCoercive X := by
  intro i B c
  obtain ⟨S,hs,hh⟩ := hX.both_coercive i B c
  exact ⟨S,hs,fun x y hx hy => hh x y hx (Or.inl hy)⟩

theorem arrivalField_coercive (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p : BraidSpace) :
    RationalCoercive (arrivalField ℓ p X) := by
  intro i B c
  obtain ⟨S,hs,hh⟩ := hX.both_coercive i B c
  refine ⟨S,hs,fun x y hx hy => hh x y hx (Or.inr ?_)⟩
  exact (le_add_of_nonneg_right (startPenalty_nonneg hℓ p y)).trans hy

end FPP3
