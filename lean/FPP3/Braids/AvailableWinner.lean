module

public import FPP3.Braids.FamilyResponse
public import FPP3.Braids.UniqueFree
public import FPP3.Braids.GateRival
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An available strict winner retains its slope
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


theorem leadWeight_strict {a' b' : Prop} {u v c d e : ℝ} (ha : a')
    (hu : u ≤ c) (hb : b' → u < v) :
    leadWeight b' a' v u c * e - leadWeight a' b' u v c * d = -d := by
  have ht : a' ∧ u ≤ c ∧ (¬b' ∨ u < v) := ⟨ha,hu,or_iff_not_imp_left.mpr
    (fun h => hb (not_not.mp h))⟩
  have hf : ¬ (b' ∧ v ≤ c ∧ (¬a' ∨ v < u)) :=
    fun h => (hb h.1).not_gt (h.2.2.resolve_left (not_not.mpr ha))
  unfold leadWeight
  rw [ite_eq_right hf,ite_eq_left ht,zero_mul,one_mul,zero_sub]

theorem UniqueFree.available (hw : UniqueFree X ℓ p w)
    (hu : ControlledWindow X ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hB : 0 ≤ B)
    (hc : freeMinimum X ℓ p - freeMinimum X ℓ q < c₀)
    (hx : w (hatTime N (j-1)) ∈ familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀)
    (e₀ : BraidSpace) :
    gatedWinner N j ℓ p q e₀ c₀ R d₀ B X = -hatDot N j ℓ p e₀ w := by
  let a := hatTime N (j-1)
  let b := hatTime N (j+1)
  have ha := hatTime_mem hN (j-1)
  have hs := familyGate_compact X ℓ p q a c₀ R d₀
  have hf : familyMinimum X ℓ p q a c₀ R d₀ = freeMinimum X ℓ p :=
    hw.1.gate_eq hX.1 hX.2.1 h hℓ ha hs hx
  have hf' : familySlope 1 N j ℓ p q e₀ a c₀ R d₀ X = hatDot N j ℓ p e₀ w :=
    hw.gate_slope hX h hℓ ha hN hs hx j e₀
  have ht : familyMinimum X ℓ p q a c₀ R d₀ ≤ comparisonCap X ℓ p q a b c₀ R + B := by
    have hh := hu.cap_lower hX h hℓ ha ((norm_nonneg _).trans hx.1) p q c₀
    rw [min_eq_left (by linarith only [hc])] at hh
    linarith only [hh,hf,hB]
  have hv (hz : (familyGate X ℓ q p a (-c₀) R d₀).Nonempty) :
      familyMinimum X ℓ p q a c₀ R d₀ < familyMinimum X ℓ q p a (-c₀) R d₀ + c₀ := by
    have hh : freeMinimum X ℓ q ≤ familyMinimum X ℓ q p a (-c₀) R d₀ :=
      freeMinimum_le_gate hX.1 hX.2.1 h hℓ ha q (familyGate_compact _ _ _ _ _ _ _ _) hz
    linarith only [hh,hf,hc]
  exact (leadWeight_strict (d:=familySlope 1 N j ℓ p q e₀ a c₀ R d₀ X)
    (e:=familySlope 1 N j ℓ q p e₀ a (-c₀) R d₀ X)
    (show (familyGate X ℓ p q a c₀ R d₀).Nonempty from ⟨_,hx⟩) ht hv).trans (congrArg Neg.neg hf')

end FPP3
