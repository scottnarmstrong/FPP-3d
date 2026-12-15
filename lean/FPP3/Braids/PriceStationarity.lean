module

public import FPP3.Braids.SteepCovariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Center invariance and Lipschitz comparison of free minima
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


theorem freeMinimum_shift (X : RationalField) (ℓ : ℝ) (x v : BraidSpace) :
    freeMinimum (translateRational 0 v X) ℓ x = freeMinimum X ℓ (x+v) := by
  have he (z : BraidPair) : freeEndpoint (translateRational 0 v X) ℓ x z =
      freeEndpoint X ℓ (x+v) ((Equiv.addRight (v,v)) z) := by
    change X (translateStep 0 unitStep) (z.1+v,z.2+v)+startPenalty ℓ x z.1 =
      X unitStep (z.1+v,z.2+v)+startPenalty ℓ (x+v) (z.1+v)
    rw [translateStep_zero,startPenalty,startPenalty,add_sub_add_right_eq_sub]
  rw [freeMinimum,freeMinimum]
  simp_rw [he]
  exact (Equiv.addRight (v,v)).iInf_comp (g := freeEndpoint X ℓ (x+v))

theorem freeMinimum_law (ht : RationalStationary ν) (ℓ : ℝ) (x : BraidSpace) :
    IdentDistrib (fun X => freeMinimum X ℓ x) (fun X => freeMinimum X ℓ 0)
      (ν : Measure RationalField) (ν : Measure RationalField) := by
  refine ⟨(freeMinimum_measurable ℓ x).aemeasurable,(freeMinimum_measurable ℓ 0).aemeasurable,?_⟩
  have he : (fun X => freeMinimum X ℓ 0) ∘ translateRational 0 x =
      (fun X => freeMinimum X ℓ x) := by
    funext X
    rw [Function.comp_apply,freeMinimum_shift,zero_add]
  rw [← he,← Measure.map_map (freeMinimum_measurable ℓ 0)
    (ht 0 x).measurable,(ht 0 x).map_eq]

theorem freeMinimum_mean (hν : InterpolatedLimit ν) (ℓ : ℝ) (x y : BraidSpace) :
    (∫ X, freeMinimum X ℓ x ∂(ν : Measure RationalField)) =
    ∫ X, freeMinimum X ℓ y ∂(ν : Measure RationalField) := by
  have ht := hν.1.2.2.2.1
  exact ((freeMinimum_law ht ℓ x).trans (freeMinimum_law ht ℓ y).symm).integral_eq

theorem freeMinimum_diff (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (p q : BraidSpace) :
    freeMinimum X ℓ p - freeMinimum X ℓ q ≤ ℓ*dist p q := by
  obtain ⟨z,hz⟩ := (freeMinimum_attained h hℓ q).1
  have he := (freeMinimum_attained h hℓ p).2 (mem_range_self z)
  have hh := (abs_le.mp (startPenalty_shift (zero_le_one.trans hℓ) z.1 p q)).2
  rw [← hz]
  simp only [freeEndpoint] at he ⊢
  linarith only [he,hh]

theorem freeMinimum_lipschitz (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (p q : BraidSpace) :
    |freeMinimum X ℓ p - freeMinimum X ℓ q| ≤ ℓ*dist p q := by
  exact abs_sub_le_iff.mpr ⟨freeMinimum_diff h hℓ p q,by
    rw [dist_comm]; exact freeMinimum_diff h hℓ q p⟩

end FPP3
