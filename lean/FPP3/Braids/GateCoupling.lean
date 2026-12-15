module

public import FPP3.Braids.SelectedGates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A simultaneous coupling on the two moving entrance neighborhoods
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


def SameGateHat (N j : ℕ) (ℓ : ℝ) (p q : BraidSpace) (c₀ R d₀ : ℝ)
    (X Y : RationalField) : Prop :=
  ∃ E, SameLocalHat N j E X Y ∧
    CoversGate d₀ (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀) E

theorem gated_hat_coupling (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (ℓ : ℝ) (p q : BraidSpace) (R : ℝ) (hd : 0 < d₀) :
    ∀ᵐ c₀ : ℝ, ∃ Q : Measure FieldTriple, LocalPair ν N j Q ∧
      ∀ᵐ z ∂Q, SameGateHat N j ℓ p q c₀ R d₀ z.1 z.2.1 ∧
        SameGateHat N j ℓ q p (-c₀) R d₀ z.1 z.2.2 := by
  filter_upwards [familyGate_separated ν ℓ p q (hatTime N (j-1))] with c₀ hc
  obtain ⟨E,J,k,h₁,h₂,he,hk,hs⟩ := selected_gates N j ℓ p q c₀ R hd
  obtain ⟨Q,hq,hu⟩ := selected_slab_coupling hν hN hj h₁ h₂ (by positivity) he hk
  refine ⟨Q,hq,?_⟩
  filter_upwards [hu,hq.1.quasiMeasurePreserving.ae hc] with z hz ht
  obtain ⟨hl,hr⟩ := hs z.1 (ht R d₀)
  exact ⟨⟨_,hz.1,hl⟩,⟨_,hz.2,hr⟩⟩

end FPP3
