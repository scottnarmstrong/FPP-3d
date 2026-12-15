module

public import FPP3.Braids.GuideAvailability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Updating one running target and preserving the other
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


def GuideStatus (X : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (τ₀ : ℕ → ℚ) (k : ℕ) (r : ℚ) (P Q : ℝ) (B₁ : Bool → ℝ)
    (Θ : Bool → ℕ → ℝ) (p : Bool) (j : ℕ) : Prop :=
  TracksTube X (Φ p) J (τ₀ 0) (τ₀ j) (τ₀ k) r P Q (Θ p j) (2*B₁ false*Q)

theorem BoxTrace.update
    (hf : BoxTrace r W Q R H₁ B₁ (2*k) a₀ z₀ (guideTest Φ J τ₀ Θ) F)
    (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (ht : TrackingPlan Θ k Q B₁)
    (hx : RegularField (F 0)) (hc : BandPrice (F 0) (τ₀ 0) (τ₀ k) E r P₀ Q)
    (hi : i₀ < 2*k) :
    (GuideStatus (F i₀) Φ J τ₀ k r P₀ Q B₁ Θ (guideColor i₀) (i₀/2) →
      GuideStatus (F (i₀+1)) Φ J τ₀ k r P₀ Q B₁ Θ (guideColor i₀) (i₀/2+1)) ∧
    ∀ j, GuideStatus (F i₀) Φ J τ₀ k r P₀ Q B₁ Θ (!guideColor i₀) j →
      GuideStatus (F (i₀+1)) Φ J τ₀ k r P₀ Q B₁ Θ (!guideColor i₀) j := by
  obtain ⟨v,hv,ho⟩ := hf i₀ hi
  obtain ⟨hs,hm,_⟩ := h.2.2.2 _ hi
  obtain ⟨ha,hl,_,he⟩ := h.times hu.1 hi
  constructor
  · intro h₀
    exact TracksTube.advance h₀ hu ho hs (hf.repair h hu hc hi)
      ((h.available hu hx hc hi).lower (hf.lower (Nat.zero_le _) hi.le)) hb
      ((h.2.2.1 _).sub (ha.trans hl.le) le_rfl) (hf.future_price hi h.2.1 (ha.trans hl.le) hc)
      ha he ((ht _).2 _ (by omega)) hv
  intro j hj
  exact TracksTube.preserve hj ho hm (h.1.monotone (Nat.zero_le _))

end FPP3
