module

public import FPP3.Braids.RepairedTrace
public import FPP3.Braids.AdaptiveLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional forcing of simultaneous anchor estimates in the two tubes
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}


def GuideForcing (ν : ProbabilityMeasure RationalField) (E' : Set BraidSpace)
    (Φ : Bool → ℚ → BraidSpace) (J : ℝ) (τ₀ a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace)
    (k : ℕ) (r : ℚ) (W Q R P : ℝ) (E : Set BraidSpace) (B₁ : Bool → ℝ)
    (ω : Bool → ℝ) (p₀ : ℝ) (X : RationalField) : Prop :=
  let μ := renewal (ν : Measure RationalField) (exteriorInfo_le (τ₀ 0) (τ₀ k) E') X
  ∀ C G, μ.real C ≤ 1/10 →
    (∀ Y Z, Y ∉ C → TypicalField Y →
      SameTimeExterior (τ₀ 0) (τ₀ k) X Y → SameSpatialActions E' X Y →
      (BandPrice Y (τ₀ 0) (τ₀ k) E r P Q → AdjustedGuide Y Z Φ J τ₀ a₀ z₀ k r W Q R B₁ ω) →
      Z ∈ G) → p₀ ≤ μ.real G

theorem BoxStrategy.guide
    (hs : BoxStrategy ν r W Q H₁ B₁ p₀ N m)
    (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (hk : 0 < k) (hω : ∀ p, |ω p| ≤ D)
    (hD : D ≤ B₁ true*Q*k) (hn : 2*k ≤ N) (hm : R ≤ (2:ℝ)^m)
    (he : IsClosed E') (hJ : R*W < J)
    (ho : ∀ i < 2*k, E' ⊆ (ball (z₀ i) J)ᶜ) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      GuideForcing ν E' Φ J τ₀ a₀ z₀ k r W Q R P₀ E B₁ ω p₀ X := by
  let Θ := guideTarget B₁ Q k ω
  have hh (i) (hi : i < 2*k) : (τ₀ 0:ℝ) ≤ a₀ i ∧ (a₀ i:ℝ)+(r:ℝ) ≤ τ₀ k ∧
      E' ⊆ (ball (z₀ i) J)ᶜ := by
    obtain ⟨hl,ha,hb,hr⟩ := h.times hu.1 hi
    exact ⟨by exact_mod_cast hl.trans ha.le,by exact_mod_cast hb.le.trans hr,ho _ hi⟩
  have hr := hu.range.2.2.2.1
  filter_upwards [hs _ hn R hm (by linarith only [hr]) J hJ _ _ E' he _ _
    (guideTest Φ J τ₀ Θ) hh (fun i j hi hj => Or.inl (h.2.1 i j hi hj))
    (h.selectors hu.1 Θ)] with X hx
  intro C G hC hG
  refine hx C G hC ?_
  rintro Y Z hy ht he' hf ⟨F,rfl,rfl,hF⟩
  exact hG _ _ hy ht he' hf (fun hc => hF.adjusted h hu hb hk hω hD ht.1 hc)

end FPP3
