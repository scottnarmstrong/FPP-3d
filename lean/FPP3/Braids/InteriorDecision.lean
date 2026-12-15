module

public import FPP3.Braids.RenewalSupport
public import FPP3.Braids.InnerViolation
public import FPP3.Braids.ExteriorRenewal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A decision on the exterior of the inner cylinder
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}


instance bandRenewal_markov (ν : ProbabilityMeasure RationalField) (a b : ℚ)
    (z : BraidSpace) (R : ℝ) : IsMarkovKernel (bandRenewal ν a b z R) :=
  renewal_markov _ _

instance incomingKernel_markov (ν : ProbabilityMeasure RationalField) (r t : ℚ)
    (z : BraidSpace) (k N : ℕ) (D₄ : ℝ) (i : Fin N) :
    IsMarkovKernel (incomingKernel ν r t z k N D₄ i) := bandRenewal_markov _ _ _ _ _

def innerSafe (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace) (s t : ℚ)
    (z : BraidSpace) (W R T : ℝ) : Set RationalField :=
  {X | (bandRenewal ν s t z (W/2) X).real (innerViolation ℓ p s t z W R T) = 0}

theorem innerSafe_exterior (ν : ProbabilityMeasure RationalField) (ℓ : ℝ)
    (p : BraidSpace) (s t : ℚ) (z : BraidSpace) (W R T : ℝ) :
    MeasurableSet[exteriorInfo s t (ball z (W/2))ᶜ] (innerSafe ν ℓ p s t z W R T) :=
  renewal_measurable (ν : Measure RationalField) (exteriorInfo_le s t (ball z (W/2))ᶜ)
    (innerViolation_measurable ℓ p s t z W R T) (measurableSet_singleton (0:ℝ))

theorem innerSafe_cuts (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hs : s ∈ Icc (0:ℚ) 1)
    (p z : BraidSpace) (t : ℚ) (W R T : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), X ∈ innerSafe ν ℓ p s t z W R T →
      X ∈ innerOrdinary s t z W T →
      ∀ i, CutWindow X ℓ (familyCenter p i) s (closedBall z R) (T/2) := by
  filter_upwards [hν.1.regular,hν.1.unit_budget,renewal_support (ν : Measure RationalField)
    (exteriorInfo_le s t (ball z (W/2))ᶜ) (innerViolation_measurable ℓ p s t z W R T)]
    with X hx hu he h
  exact (innerViolation_iff ⟨hx,hu⟩ hℓ hs).mp (he h)

theorem innerSafe_match (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hs : s ∈ Icc (0:ℚ) 1) (ht : s < t) (hW : 0 < W) (hR : 0 ≤ R) (hT : 0 ≤ T)
    (p z : BraidSpace) :
    ∀ᵐ Y ∂(ν : Measure RationalField), Y ∈ innerOrdinary s t z W T →
      ∀ (X : RationalField) (π₀ : Equiv.Perm Bool), WindowMatch X Y ℓ p s z R T π₀ →
        Y ∈ innerSafe ν ℓ p s t z W R T := by
  have hh : ∀ᵐ Y ∂(ν : Measure RationalField), TypicalField Y :=
    hν.1.regular.and hν.1.unit_budget
  filter_upwards [hh,renewal_lift (exteriorInfo_le s t (ball z (W/2))ᶜ) hh,
    exterior_renewal hν s t (isOpen_ball (x := z) (ε := W/2)).isClosed_compl]
    with Y hy hv hu he X π₀ h
  have hg : ∀ᵐ Z ∂(bandRenewal ν s t z (W/2) Y), Z ∉ innerViolation ℓ p s t z W R T := by
    filter_upwards [hv,hu] with Z hz ha
    exact h.safe ⟨ht,hW,hy.1,hz.1,ha.2⟩ hy hz hℓ hs hR hT he
  rw [ae_iff] at hg
  simp only [not_not] at hg
  change (bandRenewal ν s t z (W/2) Y) (innerViolation ℓ p s t z W R T) = 0 at hg
  exact (measureReal_eq_zero_iff).mpr hg

end FPP3
