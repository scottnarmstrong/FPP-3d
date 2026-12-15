module

public import FPP3.Braids.MeshBill
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform loss from a high-probability event on the full sample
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
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}


theorem SmallBill.loss (h : SmallBill ν n η)
    (h₁ : Measurable P₁) (h₂ : Measurable P₂) (hd : 0 ≤ d) (hB : 0 ≤ B)
    (hA : (ν : Measure RationalField).real A ≤ (dyadicSize n)^16)
    (he : ∀ o X, X ∉ A → 0 < meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o X → G₂ o X) :
    MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η 1 1) G₂ := by
  let E := toMeasurable (ν : Measure RationalField) A
  have hm : MeasurableSet E := measurableSet_toMeasurable _ _
  refine ⟨fun _ => E,fun _ => hm,?_,fun o X hE hp =>
    he o X (fun h => hE (subset_toMeasurable _ _ h)) hp⟩
  have hs : (ν : Measure RationalField).real E ≤ (dyadicSize n)^16 := by
    simpa only [E,Measure.real,measure_toMeasurable] using hA
  have hc := massCeiling_nonneg hd hB n
  have hh (o : MeshSite ν (1/5) n) :
      ∫ X in E, meshMass ν n ℓ p₀ e₀ d B P₁ P₂ o X ∂(ν : Measure RationalField) ≤
        massCeiling n d B * (ν : Measure RationalField).real E :=
    weighted_event_cost (meshMass_integrable h₁ h₂ hd hB ℓ p₀ e₀ o).2 hc
      (fun X => (meshMass_bound hd hB _ _ _ _ _ _ X).2) hm (fun _ hx _ => hx)
  unfold occupiedMass meshBill
  refine (Finset.sum_le_sum (fun o _ => hh o)).trans ?_
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_left_comm]
  exact mul_le_mul_of_nonneg_left (h _ measureReal_nonneg hs) hc

theorem SmallBill.rivals (h : SmallBill ν n η)
    (h₁ : Measurable P₁) (h₂ : Measurable P₂) (hd : 0 ≤ d) (hB : 0 ≤ B)
    (hh : (ν : Measure RationalField).real
      {X | ¬LocalizedSites X n ℓ p₀ e₀ (motionWidth ν (1/5) n) d B H (P₁ X) (P₂ X)} ≤
      (dyadicSize n)^16) :
    MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η 1 1)
      (fun o X => H < (meshSiteTime o:ℝ) ∧ RivalPrefixes X ℓ 0 p₀ (meshSiteTime o)
        (meshSitePoint o) (2*d) (4*B)) :=
  h.loss h₁ h₂ hd hB hh (fun _ _ he hp => meshMass_active (not_not.mp he) hp)

end FPP3
