module

public import FPP3.Braids.GateAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equality of the restricted optimizer sets under short free continuations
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}


theorem SameGateHat.minimum_le (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y)
    (hX : RegularField X) (hY : RegularField Y) (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ)
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀) :
    familyMinimum Y ℓ p q (hatTime N (j-1)) c₀ R d₀ ≤
      familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀ := by
  let a := hatTime N (j-1)
  have hc := familyGate_compact X ℓ p q a c₀ R d₀
  rcases (familyGate X ℓ p q a c₀ R d₀).eq_empty_or_nonempty with he|hn
  · have he' : familyGate Y ℓ p q a c₀ R d₀ = ∅ := hh.gates.symm.trans he
    unfold familyMinimum
    unfold a at he he'
    rw [he,he',gateMinimum_empty,gateMinimum_empty]
  obtain ⟨w,hw⟩ := gateOptimum_exists hX.1 hX.2.1 hℓ (hatTime_mem hN _) p hc hn
  have ha := hh.action hX hY.1 hN hj hℓ hd hw
  have hs : w a ∈ familyGate Y ℓ p q a c₀ R d₀ := hh.gates ▸ hw.2.1
  exact (gateMinimum_le_action hY.1 hY.2.1 hℓ (hatTime_mem hN _) p
    (familyGate_compact _ _ _ _ _ _ _ _) hs ha).trans_eq (sub_add_cancel _ _)

theorem SameGateHat.minimum_eq (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y)
    (hX : RegularField X) (hY : RegularField Y) (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ)
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hd' : DepartureControl Y (hatTime N (j-1)) (hatTime N (j+1)) R d₀) :
    familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀ =
      familyMinimum Y ℓ p q (hatTime N (j-1)) c₀ R d₀ :=
  le_antisymm (hh.symm.minimum_le hY hX hN hj hℓ hd') (hh.minimum_le hX hY hN hj hℓ hd)

theorem SameGateHat.transfer (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y)
    (hX : RegularField X) (hY : RegularField Y) (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ)
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hd' : DepartureControl Y (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hw : GateOptimum X ℓ p (hatTime N (j-1))
      (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀) w) :
    GateOptimum Y ℓ p (hatTime N (j-1))
      (familyGate Y ℓ p q (hatTime N (j-1)) c₀ R d₀) w := by
  have ha := hh.action hX hY.1 hN hj hℓ hd hw
  rw [hh.minimum_eq hX hY hN hj hℓ hd hd'] at ha
  exact ⟨hw.1,hh.gates ▸ hw.2.1,ha⟩

theorem SameGateHat.slope_eq (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y)
    (hX : RegularField X) (hY : RegularField Y) (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ)
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hd' : DepartureControl Y (hatTime N (j-1)) (hatTime N (j+1)) R d₀) (σ : ℝ) (e₀ : BraidSpace) :
    familySlope σ N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ X =
      familySlope σ N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ Y := by
  have he : {w | GateOptimum X ℓ p (hatTime N (j-1))
      (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀) w} =
      {w | GateOptimum Y ℓ p (hatTime N (j-1))
        (familyGate Y ℓ p q (hatTime N (j-1)) c₀ R d₀) w} :=
    Set.ext fun _ => ⟨hh.transfer hX hY hN hj hℓ hd hd',hh.symm.transfer hY hX hN hj hℓ hd' hd⟩
  unfold familySlope gateSlope gateStatistic
  rw [he]

end FPP3
