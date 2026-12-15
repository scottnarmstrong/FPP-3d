module

public import FPP3.Braids.SmallBill
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniformly localized rivals and the paths at an occupied site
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


def ThroughSite (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (t : ℚ)
    (z : BraidSpace) (V R : ℝ) :=
  ∀ w, FreeNear X ℓ p V w → dist (w t) z ≤ R

theorem throughSite_of_spread (hw : FreeNear X ℓ p₀ V w) (hV : V ≤ T)
    (hx : dist (w t) z ≤ d) (ht : t ∈ Icc (0:ℚ) 1) (hh : X ∉ freeSpread ℓ p₀ T δ) :
    ThroughSite X ℓ p₀ t z T (δ+d) := by
  intro v hv
  refine (dist_triangle (v t) (w t) z).trans (add_le_add ?_ hx)
  exact le_of_not_gt fun he => hh ⟨v,w,hv,hw.increase hV,t,ht,he⟩

noncomputable def siteRadius (n : ℕ) (d : ℝ) := 2*(dyadicSize n)^((1:ℝ)/100)+2*d

def UsableSite (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ θ L M ℓ δ : ℝ) (p : BraidSpace)
    (R K Λ τ₁ τ₂ δ₁ δ₂ d B T : ℝ) (o : MeshSite ν (1/5) n) (X : RationalField) :=
  TypicalField X ∧ StableRadii ν n S r₀ H₀ ε ζ θ L M ℓ δ p R K Λ τ₁ τ₂ δ₁ δ₂ o X ∧
  T < (meshSiteTime o:ℝ) ∧ RivalPrefixes X ℓ 0 p (meshSiteTime o) (meshSitePoint o) (2*d) (4*B) ∧
  ThroughSite X ℓ 0 (meshSiteTime o) (meshSitePoint o) (30*B) (siteRadius n d) ∧
  ThroughSite X ℓ p (meshSiteTime o) (meshSitePoint o) (30*B) (siteRadius n d)

theorem usableSite (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hB : 0 ≤ B)
    (hs : StableRadii ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ o₀ X)
    (ht : T < (meshSiteTime o₀:ℝ))
    (hr : RivalPrefixes X ℓ 0 p₀ (meshSiteTime o₀) (meshSitePoint o₀) (2*d) (4*B))
    (hd : X ∉ spreadPair ℓ p₀ (30*B) (2*(dyadicSize n)^((1:ℝ)/100))) :
    UsableSite ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ d B T o₀ X := by
  have hh : meshSiteTime o₀ ∈ Icc (0:ℚ) 1 := hatTime_mem (by positivity) _
  have hv : 4*B ≤ 30*B := by linarith only [hB]
  refine ⟨hx,hs,ht,hr,?_⟩
  obtain ⟨w,z,hw,hz,h₁,h₂,_⟩ := hr
  exact ⟨throughSite_of_spread hw hv h₁ hh (fun h => hd (.inl ((measuredSpread_iff hx hℓ).mpr h))),
    throughSite_of_spread hz hv h₂ hh (fun h => hd (.inr ((measuredSpread_iff hx hℓ).mpr h)))⟩

end FPP3
