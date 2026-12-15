module

public import FPP3.Braids.PriceWitness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint tests for two near minimizers with a closed path relation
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
variable {C₀ : Set (RationalTrajectory × RationalTrajectory)}


def pricePairBox (a b : ℚ) (B H : ℝ) (n m : ℕ)
    (C₀ : Set (RationalTrajectory × RationalTrajectory)) : Set (PriceTrial × PriceTrial) :=
  priceBox a b B n ×ˢ priceBox a b B m ∩
    {z | z.1.2 ≤ H ∧ z.2.2 ≤ H ∧ (z.1.1,z.2.1) ∈ C₀}

theorem pricePairBox_compact (a b : ℚ) (B H : ℝ) (n m : ℕ) (hC : IsClosed C₀) :
    IsCompact (pricePairBox a b B H n m C₀) :=
  ((priceBox_compact _ _ _ _).prod (priceBox_compact _ _ _ _)).inter_right
    ((isClosed_le continuous_fst.snd continuous_const).inter
      ((isClosed_le continuous_snd.snd continuous_const).inter
        (hC.preimage (continuous_fst.fst.prodMk continuous_snd.fst))))

def pricePair (a b : ℚ) (B D H τ₀ : ℝ) (C₀ : Set (RationalTrajectory × RationalTrajectory))
    (X : RationalField) (g₀ : BraidSlice) : Prop :=
  ∃ (n m : ℕ) (z : PriceTrial × PriceTrial), z ∈ pricePairBox a b B H n m C₀ ∧
    admissibleTrial a b D τ₀ X g₀ z.1 ∧ admissibleTrial a b D τ₀ X g₀ z.2

theorem pricePair_measurable (hab : a < b) (hB : B ≤ D) (H τ₀ : ℝ) (hC : IsClosed C₀)
    (h₁ : ∀ A : Set RationalField, MeasurableSet[interiorInfo a b (closedBall 0 D)] A →
      MeasurableSet (Z₁ ⁻¹' A)) (h₂ : Measurable Z₂) :
    MeasurableSet {ω | pricePair a b B D H τ₀ C₀ (Z₁ ω) (Z₂ ω)} := by
  unfold pricePair
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun n => ?_
  rw [ofPred_exists]
  refine MeasurableSet.iUnion fun m => ?_
  have hl : Prod.fst '' pricePairBox a b B H n m C₀ ⊆ priceBox a b B n := by
    rintro _ ⟨z,hz,rfl⟩
    exact hz.1.1
  have hr : Prod.snd '' pricePairBox a b B H n m C₀ ⊆ priceBox a b B m := by
    rintro _ ⟨z,hz,rfl⟩
    exact hz.1.2
  exact ((CompactObservation.admissible continuous_fst hab hB hl h₁ h₂ τ₀).and
    (CompactObservation.admissible continuous_snd hab hB hr h₁ h₂ τ₀)).measurable
      (pricePairBox_compact a b B H n m hC)

theorem pricePair_iff (hg : GlobalEnvelope X) (hab : a ≤ b)
    (hC : ∀ w w' z z', (Icc a b).EqOn w z → (Icc a b).EqOn w' z' →
      (w,w') ∈ C₀ → (z,z') ∈ C₀) :
    pricePair a b B D H τ₀ C₀ X g₀ ↔
      ∃ w w', NearPrice X a b (endpointPrice a b g₀) B D τ₀ w ∧
      NearPrice X a b (endpointPrice a b g₀) B D τ₀ w' ∧
      ActionLe X w (Icc a b) a b H ∧ ActionLe X w' (Icc a b) a b H ∧ (w,w') ∈ C₀ := by
  constructor
  · rintro ⟨n,m,z,⟨⟨hl,hr⟩,h₁,h₂,h⟩,hu,hv⟩
    exact ⟨_,_,admissibleTrial_near hg hab hl hu,admissibleTrial_near hg hab hr hv,
      hu.1.raise h₁,hv.1.raise h₂,h⟩
  rintro ⟨w,w',hw,hw',ha,ha',hc⟩
  obtain ⟨n,z,hz,h₁,h₂,h₃⟩ := nearPrice_witness hg hab hw ha
  obtain ⟨m,z',hz',h₁',h₂',h₃'⟩ := nearPrice_witness hg hab hw' ha'
  exact ⟨n,m,(z,z'),⟨⟨hz,hz'⟩,h₁,h₁',hC _ _ _ _ h₂ h₂' hc⟩,h₃,h₃'⟩

end FPP3
