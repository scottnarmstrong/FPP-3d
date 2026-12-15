module

public import FPP3.Braids.ProfileWitness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The full price through a prescribed point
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


noncomputable def throughPrice (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (t : ℚ)
    (x : BraidSpace) := arrivalPrice X ℓ p t x + departurePrice X t x

theorem throughPrice_continuous (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p : BraidSpace) (t : ℚ) :
    Continuous (throughPrice X ℓ p t) :=
  (arrivalPrice_continuous hX hℓ p t).add (departurePrice_continuous hX t)

theorem throughPrice_measurable (ℓ : ℝ) (p : BraidSpace) (t : ℚ) :
    Measurable (fun z : RationalField × BraidSpace => throughPrice z.1 ℓ p t z.2) :=
  (arrivalPrice_measurable ℓ p t).add (departurePrice_measurable t)

theorem throughPrice_competitor (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (p : BraidSpace)
    (ht : a ∈ Icc (0:ℚ) 1) (hw : ActionLe X w (Icc 0 1) 0 1 D) :
    throughPrice X ℓ p a (w a) ≤ D+initialPrice ℓ p w := by
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split ht.1 ht.2 hw
  refine (add_le_add (arrivalPrice_competitor hX hℓ p ht.1 hd)
    (departurePrice_competitor hX ht.2 he)).trans ?_
  linarith only [hde]

theorem Arrives.join (hw : Arrives X ℓ p a x w) (hz : Departs X a x w')
    (hc : RationalComposes X) (ht : a ∈ Icc (0:ℚ) 1) :
    ActionLe X (pathSplice a w w') (Icc 0 1) 0 1
      (throughPrice X ℓ p a x - initialPrice ℓ p (pathSplice a w w')) := by
  refine actionLe_splice hc ht.1 ht.2 (hw.1.trans hz.1.symm) hw.2 hz.2 ?_
  simp only [throughPrice,initialPrice,pathSplice_left _ _ _ ht.1]
  linarith

theorem throughPrice_witness (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (p x : BraidSpace) (ht : a ∈ Icc (0:ℚ) 1) :
    ∃ w, w a = x ∧ ActionLe X w (Icc 0 1) 0 1
      (throughPrice X ℓ p a x - initialPrice ℓ p w) := by
  obtain ⟨w,hw⟩ := arrivalPrice_witness hc hX hℓ p x ht.1
  obtain ⟨z,hz⟩ := departurePrice_witness hc hX x ht.2
  exact ⟨_,(pathSplice_left a w z le_rfl).trans hw.1,hw.join hz hc ht⟩

theorem freeMinimum_le_through (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (p x : BraidSpace) (ht : a ∈ Icc (0:ℚ) 1) :
    freeMinimum X ℓ p ≤ throughPrice X ℓ p a x := by
  obtain ⟨w,_,hw⟩ := throughPrice_witness hc hX (zero_le_one.trans hℓ) p x ht
  exact (freeMinimum_le_action h hℓ p hw).trans_eq (sub_add_cancel _ _)

end FPP3
