module

public import FPP3.Braids.BoxInterpolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Hölder error control before the adjustment
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


def FreshBand (X : RationalField) (a b : ℚ) (E : Set BraidSpace) (r : ℚ) (M Q : ℝ) : Prop :=
  ∀ s t : ℚ, a ≤ s → s < t → t ≤ b → ∀ x ∈ E, ∀ y ∈ E,
    |rationalError X s t x y| ≤ M * (stepSpan r s t)^((1:ℝ)/10) * Q

theorem FreshBand.uniform (h : FreshBand X a b E r M Q)
    (hr : 0 < r) (hb : b ≤ a+r) (hM : 0 ≤ M) (hQ : 0 ≤ Q) (hE : E' ⊆ E) :
    BandUniform X a b E' (M*Q) := by
  intro s t hs hst ht x hx y hy
  refine (h s t hs hst ht x (hE hx) y (hE hy)).trans ?_
  have hd : stepSpan r s t ≤ 1 :=
    (div_le_one (by exact_mod_cast hr : (0:ℝ)<r)).mpr
      (by exact_mod_cast (show t-s ≤ r by linarith))
  have he := Real.rpow_le_one (stepSpan_nonneg hr hst.le) hd
    (by norm_num : (0:ℝ) ≤ 1/10)
  exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hM he) hQ

theorem stepSpan_localTime (r o s t : ℚ) :
    (localTime r o t:ℝ) - (localTime r o s:ℝ) = stepSpan r s t := by
  simp only [localTime,Rat.cast_div,Rat.cast_sub,stepSpan]
  ring

theorem BoxInterpolation.fresh (h : BoxInterpolation ν (1/5) hr a z C v X)
    (hν : MomentLimit ν) (hu : (r:ℝ) ≤ 1) (hb : b ≤ a+r)
    (hC : 0 ≤ C) (hv : 0 ≤ v) (hR : 0 ≤ R) :
    let Q := gaugeEnvelope ν (1/5) r
    let W := √((r:ℝ)*Q)
    FreshBand X a b (closedBall z (R*W)) r
      (holderFactor (1/5) C R v * (2:ℝ)^((1:ℝ)/10)) Q := by
  let Q := gaugeEnvelope ν (1/5) r
  let W := √((r:ℝ)*Q)
  have h₀ : 0 < (r:ℝ) := by exact_mod_cast hr
  have hQ : 0 < Q := gaugeEnvelope_pos hν (by norm_num : (1:ℝ)/5 ≤ 1/3) h₀ hu
  have hW : 0 < W := Real.sqrt_pos.mpr (mul_pos h₀ hQ)
  have hp : ∀ x ∈ closedBall z (R*W), ‖localPoint W z x‖ ≤ R := by
    intro x hx
    rw [localPoint_norm hW]
    exact (div_le_iff₀ hW).mpr (mem_closedBall.mp hx)
  dsimp only
  intro s t hs hst ht x hx y hy
  obtain ⟨hs',ht'⟩ := localTime_in_step hr hs (ht.trans hb)
  have hh := RationalInterpolation.holder h (by norm_num) hC hR hv
    hs' (localTime_strict hr a hst) ht' (hp x hx) (hp y hy)
  rw [stepSpan_localTime,show ((1:ℝ)/5)/2 = (1:ℝ)/10 by norm_num,
    Real.mul_rpow (by norm_num) (stepSpan_nonneg hr hst.le),← mul_assoc] at hh
  rw [boxField_error hr hW hQ (Real.sq_sqrt (mul_pos h₀ hQ).le) a z _ hst]
  exact mul_le_mul_of_nonneg_right hh hQ.le

theorem fresh_band_tail (hR : 0 ≤ R) (hξ : 0 < ξ) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ r : ℚ, 0 < r → (r:ℝ) ≤ 1 → ∀ a b : ℚ, b ≤ a+r → ∀ z,
        let Q := gaugeEnvelope ν (1/5) r
        let W := √((r:ℝ)*Q)
        (ν : Measure RationalField).real {X | ¬ FreshBand X a b (closedBall z (R*W)) r M Q}
          ≤ ξ := by
  obtain ⟨C,hC,h⟩ := box_interpolation (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  have he := (powerBound_const (by norm_num : (0:ℝ) ≤ 5000)).exp_small zero_lt_one hξ
  obtain ⟨v,hv,hv'⟩ := (he.and (eventually_ge_atTop (0:ℝ))).exists
  simp only [neg_mul,one_mul] at hv
  refine ⟨holderFactor (1/5) C R v * (2:ℝ)^((1:ℝ)/10),
    mul_nonneg (holderFactor_nonneg (by norm_num) hC.le hR hv') (by positivity),?_⟩
  intro ν hν r hr hu a b hb z
  dsimp only
  refine (measureReal_mono ?_).trans ((h ν hν r hr hu a z v hv').trans hv)
  exact fun _ hx hh => hx (BoxInterpolation.fresh hh hν hu hb hC.le hv' hR)

end FPP3
