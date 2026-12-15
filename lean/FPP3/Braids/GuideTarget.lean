module

public import FPP3.Braids.GuideRun
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Linear targets with opposite or unequal offsets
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


noncomputable def targetSaving (B₁ : Bool → ℝ) (Q : ℝ) (k : ℕ) : ℝ :=
  4*B₁ true*Q*k

noncomputable def guideTarget (B₁ : Bool → ℝ) (Q : ℝ) (k : ℕ) (ω : Bool → ℝ)
    (p : Bool) (j : ℕ) : ℝ := (-4*B₁ true*Q + ω p / k) * j

theorem guideTarget_terminal (B₁ : Bool → ℝ) (Q : ℝ) (hk : 0 < k)
    (ω : Bool → ℝ) (p : Bool) :
    guideTarget B₁ Q k ω p k = -targetSaving B₁ Q k + ω p := by
  rw [guideTarget,targetSaving,add_mul,div_mul_cancel₀ _ (by positivity)]
  ring

theorem guideTarget_plan (hk : 0 < k) (hω : ∀ p, |ω p| ≤ D)
    (hD : D ≤ B₁ true*Q*k) : TrackingPlan (guideTarget B₁ Q k ω) k Q B₁ := by
  have hp : (0:ℝ) < k := by exact_mod_cast hk
  intro p
  refine ⟨by simp [guideTarget],?_⟩
  intro j _
  have he : |ω p / k| ≤ B₁ true*Q := by
    rw [abs_div,abs_of_pos hp,div_le_iff₀ hp]
    exact (hω p).trans hD
  obtain ⟨hl,hu⟩ := abs_le.mp he
  rw [TrackingStep,guideTarget,guideTarget,Nat.cast_succ]
  constructor <;> linarith only [hl,hu]

theorem GuidePrices.crossings (h : GuidePrices Y Φ J τ₀ k Q B₁ (guideTarget B₁ Q k ω))
    (hk : 0 < k) (p : Bool) :
    TubeTravel Y (Φ p) J (τ₀ 0) (τ₀ k) (Φ p (τ₀ 0)) (Φ p (τ₀ k))
      (-targetSaving B₁ Q k + ω p + 2*B₁ false*Q) := by
  rw [← guideTarget_terminal _ _ hk]
  exact (h p k le_rfl).1

theorem GuidePrices.lower (h : GuidePrices Y Φ J τ₀ k Q B₁ (guideTarget B₁ Q k ω))
    (hk : 0 < k) (hw : TubeTravel Y (Φ p₁) J (τ₀ 0) (τ₀ k)
      (Φ p₁ (τ₀ 0)) (Φ p₁ (τ₀ k)) C) :
    -targetSaving B₁ Q k + ω p₁ - 2*B₁ false*Q ≤ C := by
  rw [← guideTarget_terminal _ _ hk]
  exact (h p₁ k le_rfl).2 _ hw

end FPP3
