module

public import FPP3.Braids.PriceTrial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A near minimum as a countable collection of compact tests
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}
variable {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}
variable {g₀ : BraidSlice} {z₀ z₁ : PriceTrial}


def priceAttained (a b : ℚ) (D r : ℝ) (X : RationalField) (g₀ : BraidSlice) : Prop :=
  ∃ (n : ℕ) (z : PriceTrial), z ∈ priceBox a b D n ∧ pricedTrial a b X g₀ r z

theorem priceAttained_measurable (hab : a < b)
    (h₁ : ∀ A : Set RationalField, MeasurableSet[interiorInfo a b (closedBall 0 D)] A →
      MeasurableSet (Z₁ ⁻¹' A)) (h₂ : Measurable Z₂) (r : ℝ) :
    MeasurableSet {ω | priceAttained a b D r (Z₁ ω) (Z₂ ω)} := by
  unfold priceAttained
  rw [ofPred_exists]
  exact MeasurableSet.iUnion fun n =>
    (CompactObservation.priced continuous_id hab le_rfl (by rw [image_id]) h₁ h₂ r).measurable
      (priceBox_compact _ _ _ n)

theorem CompactObservation.when_active {A : Set Ω} (h : CompactObservation L J₁)
    (hA : MeasurableSet A) : CompactObservation L (fun ω z => ω ∈ A → J₁ ω z) := by
  constructor
  · intro ω
    by_cases hω : ω ∈ A
    · simpa only [hω,true_implies] using h.1 ω
    simp [hω]
  intro K hK hk
  rcases K.eq_empty_or_nonempty with hE|hE
  · simp [hE]
  have he : {ω | ∃ z ∈ K, ω ∈ A → J₁ ω z} = Aᶜ ∪ {ω | ∃ z ∈ K, J₁ ω z} := by
    ext ω
    by_cases hω : ω ∈ A
    · simp [hω]
    simp [hω]
    exact hE
  rw [he]
  exact hA.compl.union (h.2 _ hK hk)

def admissibleTrial (a b : ℚ) (D τ₀ : ℝ) (X : RationalField)
    (g₀ : BraidSlice) (z : PriceTrial) : Prop :=
  ActionLe X z.1 (Icc a b) a b z.2 ∧
  ∀ r : ℚ, priceAttained a b D r X g₀ → pricedTrial a b X g₀ (r+τ₀) z

theorem CompactObservation.admissible [SecondCountableTopology U] [RegularSpace U]
    {f : U → PriceTrial} (hf : Continuous f) (hab : a < b) (hB : B ≤ D)
    (hw : f '' L ⊆ priceBox a b B n)
    (h₁ : ∀ A : Set RationalField, MeasurableSet[interiorInfo a b (closedBall 0 D)] A →
      MeasurableSet (Z₁ ⁻¹' A)) (h₂ : Measurable Z₂) (τ₀ : ℝ) :
    CompactObservation L (fun ω z => admissibleTrial a b D τ₀ (Z₁ ω) (Z₂ ω) (f z)) := by
  have he : (fun z => (f z).1) '' L ⊆ pathWindow (Icc a b) (closedBall 0 D) n n := by
    rintro _ ⟨z,hz,rfl⟩
    exact (priceBox_mono a b hB le_rfl (hw (mem_image_of_mem f hz))).1
  refine (CompactObservation.action hf.fst hf.snd hab le_rfl le_rfl
    (Nat.cast_nonneg _) he h₁).and ?_
  exact CompactObservation.all (J := fun r : ℚ => fun ω z =>
    priceAttained a b D r (Z₁ ω) (Z₂ ω) → pricedTrial a b (Z₁ ω) (Z₂ ω) (r+τ₀) (f z))
    (fun r => (CompactObservation.priced hf hab hB hw h₁ h₂ (r+τ₀)).when_active
      (priceAttained_measurable hab h₁ h₂ r))

end FPP3
