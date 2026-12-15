module

public import FPP3.Braids.ProfileSegments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Strict preferences propagate back along minimizing prefixes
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


noncomputable def entranceDelay (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (t : ℚ)
    (x : BraidSpace) : ℝ := arrivalPrice X ℓ p t x - arrivalPrice X ℓ q t x

theorem entranceDelay_continuous (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (p q : BraidSpace) (t : ℚ) : Continuous (entranceDelay X ℓ p q t) :=
  (arrivalPrice_continuous hX hℓ p t).sub (arrivalPrice_continuous hX hℓ q t)

theorem entranceDelay_measurable (ℓ : ℝ) (p q : BraidSpace) (t : ℚ) :
    Measurable (fun z : RationalField × BraidSpace => entranceDelay z.1 ℓ p q t z.2) :=
  (arrivalPrice_measurable ℓ p t).sub (arrivalPrice_measurable ℓ q t)

theorem entranceDelay_swap (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (t : ℚ)
    (x : BraidSpace) :
    entranceDelay X ℓ q p t x = -entranceDelay X ℓ p q t x := (neg_sub _ _).symm

theorem entranceDelay_diff (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (t : ℚ)
    (x : BraidSpace) :
    entranceDelay X ℓ p q t x = throughPrice X ℓ p t x - throughPrice X ℓ q t x :=
  (add_sub_add_right_eq_sub _ _ _).symm

theorem Arrives.delay_le (hw : Arrives X ℓ p b y w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (q : BraidSpace) (ha : 0 ≤ a) (hab : a ≤ b) :
    entranceDelay X ℓ p q a (w a) ≤ entranceDelay X ℓ p q b y := by
  have hh := arrivalPrice_extend hc hX hℓ q ha hab (hw.split hc hX hℓ ha hab).2
  rw [hw.1] at hh
  unfold entranceDelay
  linarith only [hh]

theorem Arrives.delay_ge (hw : Arrives X ℓ q b y w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p : BraidSpace) (ha : 0 ≤ a) (hab : a ≤ b) :
    entranceDelay X ℓ p q b y ≤ entranceDelay X ℓ p q a (w a) := by
  have hh := hw.delay_le hc hX hℓ p ha hab
  rwa [entranceDelay_swap _ _ p q,entranceDelay_swap _ _ p q,neg_le_neg_iff] at hh

theorem FreeNear.delay_le (hw : FreeNear X ℓ p τ₀ w)
    (hc : RationalComposes X) (hX : GlobalEnvelope X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (q : BraidSpace) (ht : a ∈ Icc (0:ℚ) 1) :
    entranceDelay X ℓ p q a (w a) ≤ freeMinimum X ℓ p - freeMinimum X ℓ q + τ₀ := by
  rw [entranceDelay_diff]
  linarith only [hw.through hc hX h hℓ ht,freeMinimum_le_through hc hX h hℓ q (w a) ht]

theorem entranceDelay_abs (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (hℓ : 0 ≤ ℓ) (p q x : BraidSpace) (ht : 0 ≤ a) :
    |entranceDelay X ℓ p q a x| ≤ ℓ*dist p q := by
  have he (p q : BraidSpace) : entranceDelay X ℓ p q a x ≤ ℓ*dist p q := by
    obtain ⟨w,hw⟩ := arrivalPrice_witness hc hX hℓ q x ht
    have hh := arrivalPrice_competitor hX hℓ p ht hw.2
    rw [hw.1] at hh
    simp only [initialPrice] at hh
    unfold entranceDelay
    linarith only [hh,(abs_le.mp (startPenalty_shift hℓ (w 0) p q)).2]
  have hh := he q p
  rw [entranceDelay_swap _ _ p q,dist_comm] at hh
  exact abs_le.mpr ⟨neg_le.mp hh,he p q⟩

end FPP3
