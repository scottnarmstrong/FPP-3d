module

public import FPP3.Braids.MarkAgreement
public import FPP3.Braids.ControlledMove
public import FPP3.Braids.RouteCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Price comparisons for the renewed band and the inner lowering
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


def RenewedBand (X Y : RationalField) (a b : ℚ) (U : Set BraidSpace) (V : ℝ) :=
  TypicalField X ∧ TypicalField Y ∧ SameTimeExterior a b X Y ∧
  PassageTransfer X Y a b U V ∧ PassageTransfer Y X a b U V

def LoweredBand (Y Z : RationalField) (a b : ℚ) (z : BraidSpace) (R : ℝ)
    (U : Set BraidSpace) (V F J P : ℝ) :=
  TypicalField Y ∧ TypicalField Z ∧ CylinderAgreement Y Z a b z R ∧
  GeodesicsIn Y a b z R U ∧ CylinderError Y a b z R V ∧
  MeetingLayer Z a b z R F J ∧ FieldLe Z Y ∧ rationalCost Z a b z z ≤ -P

theorem LoweredBand.backward (h : LoweredBand Y Z₀ a b z R U V F J P₀)
    (hh : 0 ≤ F+V) : PassageTransfer Z₀ Y a b U (F+V) :=
  h.2.2.1.symm.transfer hh h.2.2.2.1 h.2.2.2.2.1 h.2.2.2.2.2.1.1

theorem LoweredBand.forward (h : LoweredBand Y Z₀ a b z R U V F J P₀) :
    PassageTransfer Y Z₀ a b U 0 :=
  h.2.2.2.2.2.2.1.passageTransfer _ _ _

theorem MarkMove.crossing (h : MarkMove ν hr H ε ζ y₀ X Y Z₀)
    (hQ : 0 < localGauge ν r) :
    rationalCost Z₀ (innerStart r y₀) (innerStop r y₀)
      (centerPosition (localWidth ν r) y₀) (centerPosition (localWidth ν r) y₀) ≤
      -(H*localGauge ν r) := by
  let t := centerTime r y₀
  let z := centerPosition (localWidth ν r) y₀
  have hh : localField ν hr t z Z₀ ∈ ballCrossing (-5) (-4) (H/8) (-H) := h.2.2.2.2.1.2.1
  have he := confinedCrossing_price (by norm_num : (-5:ℚ) < -4) hh
  rw [localField_cost,worldPoint,smul_zero,zero_add,div_le_iff₀ hQ,neg_mul] at he
  exact he

noncomputable def replacementBall (ν : ProbabilityMeasure RationalField)
    (r : ℚ) (L M : ℝ) (y : MarkCenter) :=
  closedBall (centerPosition (localWidth ν r) y) (markRadius L M*localWidth ν r)

theorem ControlledMove.renewed (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 2 ≤ H) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z)) (hx : TypicalField X) :
    let y := markCenter r (localWidth ν r) t z
    RenewedBand X Y (markStart r y) (markStop r y) (replacementBall ν r L₀ M y)
      (2*markError L₀ H*localGauge ν r) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hH' : 0 < H := by linarith only [hH]
  have hw := h.1.outer hx.1 hW hH' hy
  have he := mul_nonneg (markError_nonneg hL hH'.le) hQ.le
  have hl := h.2.1.markErrorControl hν hr' hL ht hH
  have hu := h.2.2.markErrorControl hν hr' hL ht hH
  dsimp only
  rw [show 2*markError L₀ H*localGauge ν r =
    markError L₀ H*localGauge ν r+markError L₀ H*localGauge ν r by ring]
  exact ⟨hx,h.1.1,h.1.2.2.1,hw.error_transfer he (h.2.2.mark_geodesics hν hr' hL ht hH hM) hl hu,
    hw.symm.error_transfer he (h.2.1.mark_geodesics hν hr' hL ht hH hM) hu hl⟩

end FPP3
