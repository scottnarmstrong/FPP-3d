module

public import FPP3.Braids.UnitEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform control of the unit envelope and of endpoint pairs near the minimum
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


theorem envelope_scale (hα : 0 < α) (hC : 0 ≤ C) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ X v, 0 ≤ v → RationalInterpolation X 0 α C v →
      UnitEnvelope X (K*(1+v)) := by
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (256*interpolationFactor α C)
    (by norm_num : (1:ℝ) < 2)
  let A := interpolationFactor α C
  have hp : 0 ≤ A := interpolationFactor_nonneg hα hC
  refine ⟨1+A*(32+16*n),le_add_of_nonneg_right (by positivity),?_⟩
  intro X v hv hi
  refine (interpolation_unit_envelope hα hC hn.le hi).mono ?_
  change A * (v+32+16*n) ≤ _
  linarith only [hv,mul_nonneg hp hv,mul_nonneg (mul_nonneg hp hv) (Nat.cast_nonneg (α := ℝ) n)]

theorem InterpolatedLimit.unit_envelope_tail (h : InterpolatedLimit ν) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ v : ℝ, 0 ≤ v →
      (ν : Measure RationalField).real {X | ¬ UnitEnvelope X (K*(1+v))} ≤ 5000*exp (-v) := by
  obtain ⟨C,hC,hh⟩ := h.2.2.2.2.2
  obtain ⟨K,hK,he⟩ := envelope_scale (show 0 < (1:ℝ)/3 by norm_num) hC.le
  refine ⟨K,hK,?_⟩
  intro v hv
  refine (measureReal_mono ?_).trans (hh 0 v hv)
  exact fun X hX hi => hX (he X v hv hi)

theorem InterpolatedLimit.unit_envelope (h : InterpolatedLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∃ K : ℝ, 1 ≤ K ∧ UnitEnvelope X K := by
  obtain ⟨C,hC,hh⟩ := h.unit_control
  obtain ⟨K,hK,he⟩ := envelope_scale (show 0 < (1:ℝ)/3 by norm_num) hC.le
  filter_upwards [hh] with X hX
  obtain ⟨v,hv,hi⟩ := hX 0
  exact ⟨_,one_le_mul_of_one_le_of_one_le hK (le_add_of_nonneg_right hv),he X v hv hi⟩

theorem UnitEnvelope.unit (h : UnitEnvelope X K) (x y : BraidSpace) :
    |X unitStep (x,y) - dist x y^2/2| ≤ K+(‖x‖+‖y‖)/16 := by
  have he := h 0 1 le_rfl zero_lt_one le_rfl x y
  rwa [rationalError,rationalCost_apply _ zero_lt_one,kinetic,Rat.cast_one,Rat.cast_zero,
    sub_zero,mul_one] at he

noncomputable def freeEndpoint (X : RationalField) (ℓ : ℝ) (p : BraidSpace)
    (z : BraidPair) : ℝ := X unitStep z + startPenalty ℓ p z.1

theorem freeEndpoint_lower (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R)
    (x y : BraidSpace) :
    (‖x‖+‖y‖+startPenalty ℓ p x)/8 - (K+R+2) ≤ freeEndpoint X ℓ p (x,y) := by
  have hx := (norm_sub_norm_le x p).trans (startPenalty_lower hℓ p x)
  have hy : ‖y‖-‖x‖ ≤ dist x y :=
    (norm_sub_norm_le y x).trans_eq (by rw [dist_comm,dist_eq_norm])
  change _ ≤ X unitStep (x,y) + startPenalty ℓ p x
  linarith only [hx,hy,hp,norm_nonneg p,norm_nonneg x,norm_nonneg y,
    (abs_le.mp (h.unit x y)).1,startPenalty_nonneg (zero_le_one.trans hℓ) p x,
    sq_nonneg (dist x y-1/4)]

theorem freeEndpoint_at_center (h : UnitEnvelope X K) (ℓ : ℝ) (hp : ‖p‖ ≤ R) :
    freeEndpoint X ℓ p (p,p) ≤ K+R/8 := by
  have he := (abs_le.mp (h.unit p p)).2
  rw [dist_self] at he
  change X unitStep (p,p) + startPenalty ℓ p p ≤ _
  rw [startPenalty_center]
  linarith only [he,hp]

end FPP3
