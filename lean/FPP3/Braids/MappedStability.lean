module

public import FPP3.Braids.MarkInterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A conditional bound for a measured field with exterior prices
-/

public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}


variable {Ω : Type*} {M₁ M₂ : MeasurableSpace Ω}
    {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}

theorem mapped_failure_product (hab : a < b) (hB : B ≤ D) (H τ₀ δ ℓ : ℝ)
    (hf : @Measurable _ _ M₂ (interiorInfo a b (closedBall 0 D)) Z₁)
    (hg : @Measurable _ _ M₁ _ Z₂) :
    MeasurableSet[M₁.prod M₂]
      {z : Ω × Ω | priceFailure a b B D H τ₀ δ ℓ (Z₁ z.2) (Z₂ z.1)} := by
  let : MeasurableSpace (Ω × Ω) := M₁.prod M₂
  have h₁ : @Measurable (Ω × Ω) Ω (M₁.prod M₂) M₁ Prod.fst := @measurable_fst _ _ M₁ M₂
  have h₂ : @Measurable (Ω × Ω) Ω (M₁.prod M₂) M₂ Prod.snd := @measurable_snd _ _ M₁ M₂
  exact priceFailure_measurable hab hB H τ₀ δ ℓ (Z₁:=Z₁ ∘ Prod.snd)
    (fun _ h => h₂ (hf h)) (hg.comp h₁)

variable [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

theorem mapped_failure (hab : a < b) (hB : B ≤ D) (hℓ : 0 < ℓ)
    (h₁ : M₁ ≤ mΩ) (h₂ : M₂ ≤ mΩ) (hi : Indep M₁ M₂ μ)
    (hf : @Measurable _ _ M₂ (interiorInfo a b (closedBall 0 D)) Z₁)
    (hg : @Measurable _ _ M₁ _ Z₂)
    (hν : PerturbationLaw ν)
    (hp : MeasurePreserving Z₁ μ (ν : Measure RationalField)) (hε : 0 ≤ ε)
    (h : ∀ g₀ : BraidSlice,
      (ν : Measure RationalField).real {X | ¬PriceStable X a b g₀ B D H τ₀ δ ℓ} ≤ ε) :
    let E := {ω | priceFailure a b B D H τ₀ δ ℓ (Z₁ ω) (Z₂ ω)}
    MeasurableSet E ∧
    ∀ A : Set Ω, MeasurableSet[M₁] A → μ.real (A ∩ E) ≤ ε * μ.real A := by
  refine ⟨priceFailure_measurable hab hB H τ₀ δ ℓ (Z₁:=Z₁)
    (fun _ h => h₂ _ (hf h)) (hg.mono h₁ le_rfl),?_⟩
  intro A hA
  refine independent_info_sections h₁ h₂ hi hA
    (mapped_failure_product hab hB H τ₀ δ ℓ hf hg) hε ?_
  intro x
  exact (ENNReal.toReal_mono (measure_ne_top _ _)
    (hp.measure_preimage_le {X | priceFailure a b B D H τ₀ δ ℓ X (Z₂ x)})).trans
      (priceFailure_bound hν hab.le hℓ (h (Z₂ x)))

end FPP3
