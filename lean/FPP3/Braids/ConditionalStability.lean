module

public import FPP3.Braids.PriceSections
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability conditional on any joint exterior event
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
variable {g₁ : RationalField → BraidSlice}


theorem priceFailure_representative (hν : PerturbationLaw ν) (hab : a < b)
    (hB : B ≤ D) (H τ₀ δ : ℝ) (hℓ : 0 < ℓ) (hg : Measurable g₁) :
    MeasurableSet {X | priceFailure a b B D H τ₀ δ ℓ X (g₁ X)} ∧
    ∀ᵐ X ∂(ν : Measure RationalField), priceFailure a b B D H τ₀ δ ℓ X (g₁ X) ↔
      ¬ PriceStable X a b (g₁ X) B D H τ₀ δ ℓ :=
  ⟨priceFailure_diagonal hab hB _ _ _ _ hg,hν.1.mono fun _ hX =>
    priceFailure_iff hX.2.1 hab.le hℓ⟩

theorem conditional_price_stability (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hs : 0 < s) (T : ℝ) (hB : 0 ≤ B) (hD : B < D) (H : ℝ)
    (hδ : 0 < δ) (hℓ : 0 < ℓ) (hε : 0 < ε) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∀ a b : ℚ, (b:ℝ)-a ∈ Icc s T → ∀ E : Set BraidSpace, IsClosed E →
      (∃ η : ℝ, 0 < η ∧ ∀ x ∈ closedBall (0:BraidSpace) D, ∀ y ∈ E, 3*η < dist x y) →
      ∀ g₁ : RationalField → BraidSlice, @Measurable _ _ (exteriorInfo a b E) _ g₁ →
      ∀ A : Set RationalField, MeasurableSet[exteriorInfo a b E] A →
      (ν : Measure RationalField).real {X | X ∈ A ∧ priceFailure a b B D H τ₀ δ ℓ X (g₁ X)} ≤
        ε * (ν : Measure RationalField).real A := by
  obtain ⟨τ₀,hτ,hh⟩ := uniform_price_stability hρ hr hs T hB hD H hδ hℓ hε
  refine ⟨τ₀,hτ,?_⟩
  rintro ν hν a b ht E hE ⟨η,hη,hsep⟩ g₁ hg A hA
  have hab : a < b := by exact_mod_cast (show (a:ℝ) < b from sub_pos.mp (hs.trans_le ht.1))
  refine priceFailure_sections hab hD.le (hν.interior hr _ _ hη hsep hE) hg hA hε.le ?_
  intro g
  exact priceFailure_bound (hν.scaled hr).perturbation hab.le hℓ
    (hh ν hν a b ht g g.continuous)

end FPP3
