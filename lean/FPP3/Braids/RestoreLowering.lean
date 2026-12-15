module

public import FPP3.Braids.SliceBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform price comparison for localized conditioning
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}
variable {A : Set RationalField} {Q : ProbabilityMeasure (RationalField × RationalField)}

def RegularField (X : RationalField) : Prop :=
  RationalComposes X ∧ GlobalEnvelope X ∧ ∀ a b : ℚ, SmallCorrection X a b

theorem InterpolatedLimit.regular (hν : InterpolatedLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), RegularField X :=
  hν.1.1.and (hν.global_envelope.and hν.small_correction)

theorem Lowering.regular (h : Lowering ν A Q) (hν : InterpolatedLimit ν) :
    ∀ᵐ z ∂(Q : Measure (RationalField × RationalField)), RegularField z.1 ∧ RegularField z.2 :=
  (h.1.quasiMeasurePreserving.ae hν.regular).and
    (h.2.1.quasiMeasurePreserving.ae (ae_iff.mpr (cond_absolutelyContinuous (ae_iff.mp hν.regular))))

theorem restore_all (hX : RegularField X) (hY : RegularField Y)
    (ht : SameTimeExterior (a:ℝ) (b:ℝ) X Y) (hs : SameSpatialActions Eᶜ X Y)
    (hab : a < b) (hB : 0 ≤ B) (hE : E ⊆ closedBall (0:BraidSpace) B)
    (hC : 0 ≤ C) (hg : LocalErrorGap X Y a b E C) :
    ∀ d e : ℚ, d < e → SliceBound X Y d e C := by
  intro d e hde
  refine ht.extend hX.1 hY.1 hab hC ?_ hde
  intro i j hi hij hj x y
  rw [rationalCost_apply _ hij,rationalCost_apply _ hij]
  exact sharp_restore hX.2.1 hY.2.1 hY.1 hs hX.1 hij (hX.2.2 i j) (hY.2.2 i j)
    hB hE hC (fun l m hl hlm hm => hg l m (hi.trans hl) hlm (hm.trans hj)) x y


theorem LocalLowering.restore (h : LocalLowering ν A (a:ℝ) (b:ℝ) Eᶜ Q)
    (hν : InterpolatedLimit ν) (hab : a < b) (hB : 0 ≤ B)
    (hE : E ⊆ closedBall (0:BraidSpace) B) :
    ∀ᵐ z ∂(Q : Measure (RationalField × RationalField)),
      ∀ C : ℝ, 0 ≤ C → LocalErrorGap z.1 z.2 a b E C →
      ∀ d e : ℚ, d < e → SliceBound z.1 z.2 d e C := by
  filter_upwards [h.1.regular hν,h.2] with z hr he
  intro C hC hg
  exact restore_all hr.1 hr.2 he.2.1 he.2.2 hab hB hE hC hg

theorem LocalLowering.action_equality (h : LocalLowering ν A s t E Q)
    (hν : InterpolatedLimit ν) :
    ∀ᵐ z ∂(Q : Measure (RationalField × RationalField)),
      ∀ d e : ℚ, d < e → ∀ w, (∀ i ∈ Icc d e, w i ∈ E) → ∀ D : ℝ,
      ActionLe z.1 w (Icc d e) d e D ↔ ActionLe z.2 w (Icc d e) d e D := by
  filter_upwards [h.1.regular hν,h.2] with z hr he
  intro d e hde w hw D
  exact he.2.2.all hr.1.2.1 hr.2.2.1 hde hw D

end FPP3
