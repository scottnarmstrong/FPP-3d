module

public import FPP3.Braids.GateCoupling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Agreement of exterior data and confined actions in the coupling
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


theorem hatExterior_preserves {F : RationalField → ℝ}
    (hm : Measurable[hatExteriorInfo N j] F) (he : hatExterior N j X = hatExterior N j Y) :
    F X = F Y :=
  (Measurable.factorsThrough (f:=hatExterior N j) hm) he

theorem SameGateHat.exterior (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y) :
    hatExterior N j X = hatExterior N j Y := by
  obtain ⟨_,h,_⟩ := hh
  exact h.1

theorem SameGateHat.gates (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y) :
    familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀ =
      familyGate Y ℓ p q (hatTime N (j-1)) c₀ R d₀ := by
  have he : entranceDelay X ℓ p q (hatTime N (j-1)) =
      entranceDelay Y ℓ p q (hatTime N (j-1)) :=
    funext fun x => hatExterior_preserves (entranceDelay_exterior N j ℓ p q x) hh.exterior
  rw [familyGate,familyGate,he]

theorem SameGateHat.cap (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y)
    (u v : BraidSpace) (c : ℝ) :
    comparisonCap X ℓ u v (hatTime N (j-1)) (hatTime N (j+1)) c R =
      comparisonCap Y ℓ u v (hatTime N (j-1)) (hatTime N (j+1)) c R :=
  hatExterior_preserves (comparisonCap_exterior N j ℓ u v c R) hh.exterior

theorem SameGateHat.symm (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y) :
    SameGateHat N j ℓ p q c₀ R d₀ Y X := by
  have he := hh.gates
  obtain ⟨E,hE,h⟩ := hh
  exact ⟨E,hE.symm,he ▸ h⟩

def DepartureControl (X : RationalField) (a b : ℚ) (R d₀ : ℝ) : Prop :=
  ∀ x : BraidSpace, ‖x‖ ≤ R → ∀ w, Departs X a x w →
    ∀ t ∈ Icc a b, dist x (w t) ≤ d₀/8

theorem SameGateHat.action (hh : SameGateHat N j ℓ p q c₀ R d₀ X Y)
    (hX : RegularField X) (hY : RationalComposes Y) (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ)
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hw : GateOptimum X ℓ p (hatTime N (j-1))
      (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀) w) :
    ActionLe Y w (Icc 0 1) 0 1
      (familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀ - initialPrice ℓ p w) := by
  obtain ⟨_,h,hc⟩ := hh
  have hr := (hw.profiles hX.1 hX.2.1 hℓ (hatTime_mem hN _)
    (familyGate_compact _ _ _ _ _ _ _ _)).2
  exact h.action hX.2.1 hY hN hj (fun t ht =>
    hc _ hw.2.1 _ (hd _ hw.2.1.1 _ hr t ht)) hw.2.2

end FPP3
