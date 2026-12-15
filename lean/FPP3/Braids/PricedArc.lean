module

public import FPP3.Braids.MidpointMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geodesic subsegments and a whole-interval comparison to staying put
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
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


def PricedArc (X : RationalField) (a b : ℚ) (v : ℝ) (w : RationalTrajectory) : Prop :=
  (∀ i j l : ℚ, a ≤ i → i < j → j < l → l ≤ b →
    rationalCost X i j (w i) (w j) + rationalCost X j l (w j) (w l) =
      rationalCost X i l (w i) (w l)) ∧
  (a < b → ∃ t ∈ Icc a b, rationalCost X a b (w a) (w b) ≤
    rationalCost X a b (w t) (w t) + v*dist (w a) (w b))

theorem Arrives.pricedArc (hw : Arrives X ℓ p a x w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (hl : ℓ ≤ v) :
    PricedArc X 0 a v w := by
  constructor
  · intro i j l hi hij hjl hl'
    have h₁ := hw.segment hc hX hℓ hi hij (hjl.le.trans hl')
    have h₂ := hw.segment hc hX hℓ (hi.trans hij.le) hjl hl'
    have h₃ := hw.segment hc hX hℓ hi (hij.trans hjl) hl'
    linarith only [h₁,h₂,h₃]
  intro ha
  refine ⟨a,right_mem_Icc.mpr ha.le,?_⟩
  have he := hw.segment hc hX hℓ le_rfl ha le_rfl
  have hh := arrivalPrice_chord hc hX hℓ p le_rfl ha (w a) (w a)
  have hp := (abs_le.mp (startPenalty_lipschitz hℓ p (w 0) (w a))).1
  rw [arrivalPrice_zero] at he hh
  linarith only [he,hh,hp,mul_le_mul_of_nonneg_right hl (show 0 ≤ dist (w 0) (w a) from dist_nonneg)]

theorem Departs.pricedArc (hw : Departs X a x w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hv : 0 ≤ v) :
    PricedArc X a 1 v w := by
  constructor
  · intro i j l hi hij hjl hl
    have h₁ := hw.segment hc hX hi hij (hjl.le.trans hl)
    have h₂ := hw.segment hc hX (hi.trans hij.le) hjl hl
    have h₃ := hw.segment hc hX hi (hij.trans hjl) hl
    linarith only [h₁,h₂,h₃]
  intro ha
  refine ⟨a,left_mem_Icc.mpr ha.le,?_⟩
  have he := hw.segment hc hX le_rfl ha le_rfl
  have hh := departurePrice_chord hc hX ha le_rfl (w a) (w a)
  rw [departurePrice_one] at he hh
  linarith only [he,hh,mul_nonneg hv (show 0 ≤ dist (w a) (w 1) from dist_nonneg)]

end FPP3
