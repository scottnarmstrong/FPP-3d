module

public import FPP3.Braids.RampTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantitative diameter of all near-optimal increments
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


theorem priceIncrement_spread (hν : PerturbationLaw ν) (ℓ : ℝ)
    (p : BraidSpace) (hB : 0 ≤ B) (hκ : 0 < κ) (hτ : 0 < τ₀) (hsmall : 16*τ₀ ≤ κ)
    (hu : u ∈ Icc (0:ℚ) 1) :
    (ν : Measure RationalField).real
      (vectorSpread 0 1 (initialPrice ℓ p) (trackIncrement u) B (B+1) τ₀ (2*κ)) ≤
      128*(2*B+1)*τ₀/κ^2 := by
  refine (vectorSpread_tail hκ.le (ε := 64*(2*B+1)*τ₀/κ^2) ?_).trans_eq (by ring)
  intro e₀ he
  have h₁ := rampTrack_left hu.2 e₀
  have h₂ := rampTrack_right hu.1 e₀
  have ht := shiftTangent_invariant hu.1 hu.2 h₁ h₂ (rampTrack_invariant hu e₀ ℓ p)
  have hc := bentTrack_regular hu.1 hu.2 h₁ h₂ (rampTrack_bound hu he)
  have hp : TracksIn 0 1 1 (rampTrack u e₀) := fun l _ => rampTrack_bound hu he l
  have hr (w : RationalTrajectory) (hw : TracksIn 0 1 B w) :
      |actionCutSlope 0 u 1 e₀ 0 w| ≤ 2*B := by
    simpa only [he,norm_zero,add_zero,mul_one] using actionCutSlope_bound hu.1 hu.2 e₀ 0 hw
  rw [← rampTrack_slope]
  refine (price_perturbation hν hu.1 hu.2 h₁ h₂ hc hp (d₀ := 1) (by linarith)
    (initialPrice_local ℓ p) (actionCutSlope_local hu.1 hu.2 _ _)
    (initialPrice_continuous ℓ p) (actionCutSlope_continuous _ _ _ _ _) ht hr zero_lt_one hκ
    (by positivity) hτ (by linarith)).trans ?_
  have hl : 0 ≤ (u:ℝ) := by exact_mod_cast hu.1
  have hh : (u:ℝ) ≤ 1 := by exact_mod_cast hu.2
  rw [rampTrack_energy _ he,abs_of_nonneg hl,mul_one,one_mul]
  gcongr

theorem pricePosition_variation (w w' : RationalTrajectory) (u : ℚ) :
    dist (w u) (w' u) ≤ dist (w 0) (w' 0) + dist (trackIncrement u w) (trackIncrement u w') := by
  have hh := dist_add_add_le (w 0) (trackIncrement u w) (w' 0) (trackIncrement u w')
  simpa only [trackIncrement,add_sub_cancel] using hh

theorem pricePosition_spread (hν : PerturbationLaw ν) (hℓ : 1 ≤ ℓ)
    (hp : ‖p‖ ≤ R) (hB : 0 ≤ B) (hκ : 0 < κ) (hτ : 0 < τ₀) (hsmall : 16*τ₀ ≤ κ)
    (hu : u ∈ Icc (0:ℚ) 1) :
    (ν : Measure RationalField).real
      (vectorSpread 0 1 (initialPrice ℓ p) (fun w => w u) B (B+1) τ₀
        (4*(1+(B+R))^3*κ+2*κ)) ≤ (256*ℓ+128*(2*B+1))*τ₀/κ^2 := by
  refine (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans
    ((add_le_add (initialPosition_spread hν hℓ hp hB hκ hτ hsmall)
      (priceIncrement_spread hν ℓ p hB hκ hτ hsmall hu)).trans_eq (by ring)))
  rintro X ⟨w,z,hw,hz,h⟩
  rcases lt_or_ge (4*(1+(B+R))^3*κ) (dist (w 0) (z 0)) with he|he
  · exact Or.inl ⟨w,z,hw,hz,he⟩
  exact Or.inr ⟨w,z,hw,hz,by linarith only [h,he,pricePosition_variation w z u]⟩

end FPP3
