module

public import FPP3.Braids.MotionScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A simultaneous failure probability over scales and translated windows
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
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem scaleObservation_tail (h : ∀ o : ℚ,
    (motionLaw ν ρ k : Measure RationalField).real
      {X | ¬RationalInterpolation X o ρ C v} ≤ 5000*exp (-v)) :
    (ν : Measure RationalField).real {X | ¬ScaleObservation ν ρ C v k X} ≤
      ((2:ℝ)^(k+1)+1) * (5000*exp (-v)) := by
  let D (i : Fin (2^(k+1)+1)) :=
    {X | ¬RationalInterpolation X ((i.val:ℚ)/2) ρ C v}
  have hh (i : Fin (2^(k+1)+1)) :
      (ν : Measure RationalField).real (motionField ν ρ k ⁻¹' D i) ≤ 5000*exp (-v) :=
    (ENNReal.toReal_mono (measure_ne_top _ _)
      ((motionField_preserving ν ρ k).measure_preimage_le (D i))).trans (h _)
  have he : {X | ¬ScaleObservation ν ρ C v k X} ⊆ ⋃ i, motionField ν ρ k ⁻¹' D i := by
    intro X hx
    obtain ⟨i,hi⟩ := not_forall.mp hx
    exact mem_iUnion.mpr ⟨i,hi⟩
  refine (measureReal_mono he).trans ((measureReal_iUnion_fintype_le _).trans
    ((Finset.sum_le_sum (fun i _ => hh i)).trans_eq ?_))
  simp

theorem motion_observations_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ n : ℕ, ∀ v : ℝ, 0 ≤ v →
      (ν : Measure RationalField).real {X | ¬MotionObservations ν ρ C v n X} ≤
        ((n:ℝ)+1) * (((2:ℝ)^(n+1)+1) * (5000*exp (-v))) := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ (by linarith)
  refine ⟨C,hC,fun ν hν n v hv => ?_⟩
  let D (k : Fin (n+1)) := {X | ¬ScaleObservation ν ρ C v k.val X}
  have he : {X | ¬MotionObservations ν ρ C v n X} ⊆ ⋃ k, D k := by
    intro X hx
    by_contra hn
    exact hx fun k hk => Classical.byContradiction fun hu => hn (mem_iUnion.mpr ⟨⟨k,Nat.lt_succ_of_le hk⟩,hu⟩)
  have hd (k : Fin (n+1)) : (ν : Measure RationalField).real (D k) ≤
      ((2:ℝ)^(n+1)+1) * (5000*exp (-v)) := by
    refine (scaleObservation_tail
      (fun o => hh _ (motionLaw_scaled hν hr k.val) o v hv)).trans ?_
    exact mul_le_mul_of_nonneg_right (add_le_add
      (pow_le_pow_right₀ (by norm_num) (Nat.succ_le_of_lt k.isLt)) le_rfl) (by positivity)
  refine (measureReal_mono he).trans ((measureReal_iUnion_fintype_le D).trans
    ((Finset.sum_le_sum (fun i _ => hd i)).trans_eq ?_))
  simp

end FPP3
