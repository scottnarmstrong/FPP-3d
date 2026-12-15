module

public import FPP3.Braids.GuideTarget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The ordered changes retained for the analysis of competing paths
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


def RepairedTrace (r : ℚ) (W R : ℝ) (N : ℕ) (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace)
    (F : ℕ → RationalField) : Prop :=
  ∀ i < N, FieldLe (F (i+1)) (F i) ∧
    CylinderAgreement (F i) (F (i+1)) (a₀ i) (a₀ i+r) (z₀ i) (4*W) ∧
    BoxRepair (F (i+1)) (a₀ i) r (z₀ i) W R

def AdjustedGuide (X Y : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (τ₀ a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (k : ℕ) (r : ℚ) (W Q R : ℝ)
    (B₁ : Bool → ℝ) (ω : Bool → ℝ) : Prop :=
  RegularField Y ∧ FieldLe Y X ∧ GuidePrices Y Φ J τ₀ k Q B₁ (guideTarget B₁ Q k ω) ∧
  ∃ F, F 0 = X ∧ F (2*k) = Y ∧ RepairedTrace r W R (2*k) a₀ z₀ F

theorem BoxTrace.adjusted
    (hf : BoxTrace r W Q R H₁ B₁ (2*k) a₀ z₀ (guideTest Φ J τ₀ (guideTarget B₁ Q k ω)) F)
    (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (hk : 0 < k) (hω : ∀ p, |ω p| ≤ D)
    (hD : D ≤ B₁ true*Q*k)
    (hx : RegularField (F 0)) (hc : BandPrice (F 0) (τ₀ 0) (τ₀ k) E r P₀ Q) :
    AdjustedGuide (F 0) (F (2*k)) Φ J τ₀ a₀ z₀ k r W Q R B₁ ω := by
  refine ⟨?_,hf.lower (Nat.zero_le _) le_rfl,
    hf.prices h hu hb (guideTarget_plan hk hω hD) hx hc,F,rfl,rfl,?_⟩
  · obtain ⟨_,_,ho⟩ := hf (2*k-1) (by omega)
    rw [show 2*k-1+1 = 2*k by omega] at ho
    exact ho.2.1.2.2.2.1
  intro i hi
  obtain ⟨_,_,ho⟩ := hf i hi
  exact ⟨ho.1,ho.2.1,hf.repair h hu hc hi⟩

end FPP3
