module

public import FPP3.Braids.CutAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A countable exhaustion of the trajectory class used for comparison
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


def RegularTrack (a b : ℚ) (w : RationalTrajectory) : Prop :=
  ∃ B H : ℝ, w ∈ pathWindow (Icc a b) univ B H

theorem RegularTrack.window (h : RegularTrack a b w) :
    ∃ n : ℕ, w ∈ pathWindow (Icc a b) univ n n := by
  obtain ⟨B,H,hw⟩ := h
  obtain ⟨n,hn⟩ := exists_nat_ge (max B H)
  exact ⟨n,pathWindow_mono ((le_max_left _ _).trans hn) ((le_max_right _ _).trans hn) hw⟩

theorem RegularTrack.add (h : RegularTrack a b w) (h' : RegularTrack a b w') :
    RegularTrack a b (w+w') := by
  obtain ⟨B,H,hw⟩ := h
  obtain ⟨B',H',hw'⟩ := h'
  refine ⟨B+B',H+H',?_,fun _ _ => mem_univ _,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right,Pi.add_apply]
    exact (norm_add_le _ _).trans (add_le_add (pathWindow_norm hw l) (pathWindow_norm hw' l))
  intro l hl m hm h
  rw [Pi.add_apply,Pi.add_apply,add_mul]
  exact (dist_add_add_le _ _ _ _).trans (add_le_add
    (pathWindow_modulus hw hl hm h) (pathWindow_modulus hw' hl hm h))

theorem RegularTrack.smul (h : RegularTrack a b w) (θ : ℝ) :
    RegularTrack a b (θ • w) := by
  obtain ⟨B,H,hw⟩ := h
  refine ⟨|θ| * B,|θ| * H,?_,fun _ _ => mem_univ _,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right,Pi.smul_apply,norm_smul,Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (pathWindow_norm hw l) (abs_nonneg _)
  intro l hl m hm h
  rw [Pi.smul_apply,Pi.smul_apply,dist_eq_norm,← smul_sub,norm_smul,Real.norm_eq_abs,
    ← dist_eq_norm,mul_assoc]
  exact mul_le_mul_of_nonneg_left (pathWindow_modulus hw hl hm h) (abs_nonneg _)

theorem RegularTrack.sub (h : RegularTrack a b w) (h' : RegularTrack a b w') :
    RegularTrack a b (w-w') := by
  rw [sub_eq_add_neg,← neg_one_smul ℝ w']
  exact h.add (h'.smul _)

theorem action_regularTrack (hX : GlobalEnvelope X) (hab : a ≤ b)
    (h : ActionLe X w (Icc a b) a b D) :
    RegularTrack a b ((Icc a b).indicator w) := by
  obtain ⟨K,hK,hl⟩ := hX a b
  have ht : 0 ≤ (b:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast hab)
  exact ⟨_,_,action_zero_window hl hK ht le_rfl (Subset.refl _) (left_mem_Icc.mpr hab)
    (right_mem_Icc.mpr hab) le_rfl h (fun _ _ => mem_univ _)⟩

end FPP3
