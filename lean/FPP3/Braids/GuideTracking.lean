module

public import FPP3.Braids.GuideUpdate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous control of all anchored prices in the final field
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


def GuidePrices (X : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (τ₀ : ℕ → ℚ) (k : ℕ) (Q : ℝ) (B₁ : Bool → ℝ) (Θ : Bool → ℕ → ℝ) : Prop :=
  ∀ p j, j ≤ k → TubePrice X (Φ p) J (τ₀ 0) (τ₀ j) (Θ p j) (2*B₁ false*Q)

theorem BoxTrace.status
    (hf : BoxTrace r W Q R H₁ B₁ (2*k) a₀ z₀ (guideTest Φ J τ₀ Θ) F)
    (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (ht : TrackingPlan Θ k Q B₁)
    (hx : RegularField (F 0)) (hc : BandPrice (F 0) (τ₀ 0) (τ₀ k) E r P₀ Q)
    (hj : j₀ ≤ k) :
    ∀ p, GuideStatus (F (2*j₀)) Φ J τ₀ k r P₀ Q B₁ Θ p j₀ := by
  induction j₀ with
  | zero =>
    intro p
    have h₀ := (ht p).1
    unfold GuideStatus
    rw [h₀,Nat.mul_zero]
    obtain ⟨_,hq,hp,_,_,hJ⟩ := hu.range
    obtain ⟨_,h₁,h₂,h₃,_⟩ := hb.bounds false
    have hh : 0 ≤ B₁ false := by linarith only [h₁,h₂,h₃,hp]
    exact TracksTube.initial (h.2.2.1 _) hc (zero_le_one.trans hp) hq.le hJ (by positivity)
  | succ j ih =>
    have he := hf.update h hu hb ht hx hc (i₀:=2*j) (by omega)
    have ho := hf.update h hu hb ht hx hc (i₀:=2*j+1) (by omega)
    rw [guideColor_even,show 2*j/2 = j by omega] at he
    rw [guideColor_odd,show (2*j+1)/2 = j by omega] at ho
    have hi := ih (Nat.le_of_succ_le hj)
    rw [show 2*(j+1) = 2*j+1+1 by omega]
    intro p
    cases p
    · exact ho.1 (he.2 j (hi false))
    exact ho.2 (j+1) (he.1 (hi true))

theorem BoxTrace.prices
    (hf : BoxTrace r W Q R H₁ B₁ (2*k) a₀ z₀ (guideTest Φ J τ₀ Θ) F)
    (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (ht : TrackingPlan Θ k Q B₁)
    (hx : RegularField (F 0)) (hc : BandPrice (F 0) (τ₀ 0) (τ₀ k) E r P₀ Q) :
    GuidePrices (F (2*k)) Φ J τ₀ k Q B₁ Θ := by
  intro p j hj
  have he := (hf.status h hu hb ht hx hc hj p).2
  exact hf.earlier (by omega) le_rfl (h.1.monotone (Nat.zero_le _))
    (fun l hl hl' => (h.1.monotone (by omega : j ≤ l/2)).trans (h.times hu.1 hl').2.1.le) he

end FPP3
