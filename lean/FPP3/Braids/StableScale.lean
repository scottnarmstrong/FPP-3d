module

public import FPP3.Braids.VisitStability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Retained coarse radii in site coordinates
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
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}


def RegularScale (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (r t : ℚ) (z : BraidSpace) (L : ℝ) :=
  ∃ hr : 0 < r, (r:ℝ) ≤ 1 ∧ 12*r ≤ t ∧ t ≤ 1 ∧
    localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100) ∧
    LocalCorrection (localField ν hr t z X) r L

def StableScale (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (r t : ℚ) (z : BraidSpace) (L H τ₁ τ₂ δ₁ δ₂ : ℝ) :=
  RegularScale ν X ℓ r t z L ∧
  ∀ q : BraidSpace, q = 0 ∨ q = p →
    VisitsStable ν X ℓ q r t z H τ₁ δ₁ ∧ VisitsStable ν X ℓ q r t z H τ₂ δ₂

theorem ReadyRadius.visits (h : ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o₀ X)
    (hν : MomentLimit ν) (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hL : 0 ≤ L₀) (hH : 1 ≤ H)
    (ht : (r₀ k:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (hs : BothStable ν X ℓ p₀ (visitBound L₀ H+1) (visitAction L₀ H) (visitModulus L₀ H)
      τ₁ τ₂ δ₁ δ₂ (r₀ k) (meshCenter ν (r₀ k) o₀)) :
    StableScale ν X ℓ p₀ (r₀ k) (meshSiteTime o₀) (meshSitePoint o₀) L₀ H
      (min 1 τ₁) (min 1 τ₂) δ₁ δ₂ := by
  obtain ⟨hr,hr',_,_,hy,hc,hv,_⟩ := h
  have he := (hc.1 _ hr ht).2
  have h₀ : meshSiteTime o₀ ∈ Icc (0:ℚ) 1 := hatTime_mem (by positivity) _
  have hu := (markCenter_time hr (localWidth ν (r₀ k)) (meshSiteTime o₀) (meshSitePoint o₀)).1
  refine ⟨⟨hr,hr',hy.1.trans hu,h₀.2,hv,he⟩,?_⟩
  rintro q (rfl|rfl)
  · exact ⟨hs.1.1.visits hx hℓ hν hr hr' h₀ he hL hH hv hy,
      hs.2.1.visits hx hℓ hν hr hr' h₀ he hL hH hv hy⟩
  exact ⟨hs.1.2.visits hx hℓ hν hr hr' h₀ he hL hH hv hy,
      hs.2.2.visits hx hℓ hν hr hr' h₀ he hL hH hv hy⟩

end FPP3
