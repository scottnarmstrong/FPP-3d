module

public import FPP3.Braids.ResolutionRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling a correction while moving both times and endpoints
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
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}

def ChordModulus (X : RationalField) (o : ℚ) (B η D : ℝ) : Prop :=
  ∀ a b a' b' : ℚ, o ≤ a → a < b → b ≤ o+1 → o ≤ a' → a' < b' → b' ≤ o+1 →
    ∀ x y p q : BraidSpace, ‖x‖ ≤ B → ‖y‖ ≤ B → ‖p‖ ≤ B → ‖q‖ ≤ B →
    |(a:ℝ)-a'| ≤ η → |(b:ℝ)-b'| ≤ η → dist x p ≤ η → dist y q ≤ η →
    |rationalError X a' b' p q - rationalError X a b x y| ≤ D

theorem duration_difference (ha : |(a:ℝ)-a'| ≤ η) (hb : |(b:ℝ)-b'| ≤ η) :
    |((b:ℝ)-a)-((b':ℝ)-a')| ≤ 2*η := by
  rw [abs_le]
  constructor <;> linarith only [(abs_le.mp ha).1,(abs_le.mp ha).2,
    (abs_le.mp hb).1,(abs_le.mp hb).2]

theorem kinetic_move (hr : 0 < r) (ht : r ≤ t) (hs : r ≤ s)
    (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hp : ‖p‖ ≤ H) (hq : ‖q‖ ≤ H)
    (hd : |t-s| ≤ 2*η) (hxp : dist x p ≤ η) (hyq : dist y q ≤ η) :
    |kinetic t x y - kinetic s p q| ≤ 4*(kineticSlope H r*η) := by
  have he : 0 ≤ η := dist_nonneg.trans hxp
  have hl := kinetic_variation hr ht hs hx hp hy hd (hxp.trans (by linarith))
  have hu := kinetic_variation hr hs hs hy hq hp
    (show |s-s| ≤ 2*η by rw [sub_self,abs_zero]; positivity) (hyq.trans (by linarith))
  rw [kinetic_comm _ y,kinetic_comm _ q] at hu
  exact (abs_sub_le _ (kinetic s p y) _).trans
    ((add_le_add hl hu).trans_eq (by ring))

theorem chord_modulus (hS : ShortCorrection X o (o+1) B (2*α) 1)
    (hM : RationalModulus X o (o+1) α B η 6)
    (hr : 0 < r) (hr' : r ≤ α) (hB : B ≤ H)
    (hη : η ≤ r/2) (hk : kineticSlope H r * η ≤ 1) :
    ChordModulus X o B η 10 := by
  intro a b a' b' ha hab hb ha' hab' hb' x y p q hx hy hp hq h₁ h₂ hxp hyq
  have hd := duration_difference h₁ h₂
  by_cases hh : α ≤ (b:ℝ)-a ∧ α ≤ (b':ℝ)-a'
  · have he := hM a b a' b' ha hb hh.1 ha' hb' hh.2 x y p q hx hy hp hq h₁ h₂ hxp hyq
    have hu := kinetic_move hr (hr'.trans hh.1) (hr'.trans hh.2)
      (hx.trans hB) (hy.trans hB) (hp.trans hB) (hq.trans hB) hd hxp hyq
    rw [rationalError,rationalError,abs_le]
    constructor <;> linarith only [(abs_le.mp hu).1,(abs_le.mp hu).2,
      (abs_le.mp he).1,(abs_le.mp he).2,hk]
  have hs : (b:ℝ)-a ≤ 2*α ∧ (b':ℝ)-a' ≤ 2*α := by
    rcases not_and_or.mp hh with hl | hl <;>
      constructor <;> linarith only [hl,(abs_le.mp hd).1,(abs_le.mp hd).2,hη,hr',hr]
  have hu := hS a b ha hab hb hs.1 x y hx hy
  have hv := hS a' b' ha' hab' hb' hs.2 p q hp hq
  exact (abs_sub _ _).trans ((add_le_add hv hu).trans (by norm_num))

end FPP3
