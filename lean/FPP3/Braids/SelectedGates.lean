module

public import FPP3.Braids.GateContainment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Covering both random entrance neighborhoods by separated closed sets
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


def CoversGate (d₀ : ℝ) (S E : Set BraidSpace) : Prop :=
  ∀ x ∈ S, ∀ y, dist x y ≤ d₀/8 → y ∈ E

theorem selected_gates (N j : ℕ) (ℓ : ℝ) (p q : BraidSpace) (c₀ R : ℝ) (hd : 0 < d₀) :
    ∃ (E J : ℕ → Set BraidSpace) (ι₀ : RationalField → ℕ),
      (∀ i, IsClosed (E i)) ∧ (∀ i, IsClosed (J i)) ∧
      (∀ i, ∀ x ∈ E i, ∀ y ∈ J i, 3*(d₀/10) < dist x y) ∧
      Measurable[hatExteriorInfo N j] ι₀ ∧
      ∀ X, (∀ x ∈ familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀,
        ∀ y ∈ familyGate X ℓ q p (hatTime N (j-1)) (-c₀) R d₀, d₀ ≤ dist x y) →
        CoversGate d₀ (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀) (E (ι₀ X)) ∧
        CoversGate d₀ (familyGate X ℓ q p (hatTime N (j-1)) (-c₀) R d₀) (J (ι₀ X)) := by
  obtain ⟨T,ht,hs⟩ := entrance_catalogue d₀
  let A (i : ℕ) : Set RationalField :=
    {X | familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀ ⊆ innerCover d₀ (T i).1 ∧
      familyGate X ℓ q p (hatTime N (j-1)) (-c₀) R d₀ ⊆ innerCover d₀ (T i).2}
  have ha (i : ℕ) : MeasurableSet[hatExteriorInfo N j] (A i) :=
    (familyGate_cover_exterior N j ℓ p q c₀ R d₀ (T i).1).inter
      (familyGate_cover_exterior N j ℓ q p (-c₀) R d₀ (T i).2)
  obtain ⟨k,hk,hk'⟩ := @measurable_first_cover RationalField (hatExteriorInfo N j) A ha
  refine ⟨fun i => outerCover d₀ (T i).1,fun i => outerCover d₀ (T i).2,k,
    fun _ => outerCover_closed _ _,fun _ => outerCover_closed _ _,ht,hk,?_⟩
  intro X hx
  obtain ⟨I,hi,h₁,h₂⟩ := coverPair_exists hd (familyGate_compact _ _ _ _ _ _ _ _)
    (familyGate_compact _ _ _ _ _ _ _ _) hx
  obtain ⟨i,he⟩ := hs I hi
  have hh : X ∈ A i := by
    unfold A
    rw [he]
    exact ⟨h₁,h₂⟩
  obtain ⟨hu,hv⟩ := hk' X ⟨i,hh⟩
  exact ⟨fun _ h _ => cover_expansion hd (hu h),fun _ h _ => cover_expansion hd (hv h)⟩

end FPP3
