module

public import FPP3.Braids.StableScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The retained sites and the deterministic coarse catalogue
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


def SiteInput (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ) (r₀ : ℕ → ℚ)
    (ℓ : ℝ) (p : BraidSpace) (L H τ₁ τ₂ δ₁ δ₂ d B : ℝ)
    (o : MeshSite ν (1/5) n) (X : RationalField) :=
  let t := meshSiteTime o
  let z := meshSitePoint o
  TypicalField X ∧ RivalPrefixes X ℓ 0 p t z (2*d) (4*B) ∧
  (∀ q : BraidSpace, q = 0 ∨ q = p → ThroughSite X ℓ q t z (30*B) (siteRadius n d)) ∧
  ∃ J ⊆ S, (99:ℝ)/100*S.card < J.card ∧
    ∀ j ∈ J, StableScale ν X ℓ p (r₀ j) t z L H τ₁ τ₂ δ₁ δ₂

def CoarseRows (ν : ProbabilityMeasure RationalField) (n : ℕ) (a b c : ℝ)
    (S : Finset ℕ) (r₀ : ℕ → ℚ) :=
  c*(n:ℝ) ≤ S.card ∧ RecordedRows ν S r₀ ∧
  ∀ j ∈ S, 0 < r₀ j ∧ (r₀ j:ℝ) ∈ Ioc (dyadicSize (j+1)) (dyadicSize j) ∧
    (r₀ j:ℝ) ∈ Icc ((dyadicSize n)^b) ((dyadicSize n)^a) ∧ j ≤ n

theorem PreparedRows.coarse
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (hν : MomentLimit ν) (hb : b₀ ≤ 1) (hr : RecordedRows ν S r₀) :
    CoarseRows ν n a₀ b₀ δ₀ S r₀ := by
  refine ⟨h.2.2.2.2.2.1,hr,?_⟩
  intro j hj
  obtain ⟨ha,ht,_⟩ := h.markRows hν j hj
  exact ⟨ha,ht,h.2.2.2.2.2.2.2.1 j hj,(h.scales hb hj).2.2⟩

theorem UsableSite.input
    (h : UsableSite ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀
      (visitBound L₀ H+1) (visitAction L₀ H) (visitModulus L₀ H) τ₁ τ₂ δ₁ δ₂ d B T o₀ X)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hL : 0 ≤ L₀) (hH : 1 ≤ H)
    (hδ : δ ≤ 1/200) (hr : CoarseRows ν n a₀ b₀ δ₀ S r₀) :
    SiteInput ν n S r₀ ℓ p₀ L₀ H (min 1 τ₁) (min 1 τ₂) δ₁ δ₂ d B o₀ X := by
  obtain ⟨hx,⟨J,hJ,hj,he⟩,_,hw,h₁,h₂⟩ := h
  refine ⟨hx,hw,?_,J,hJ,?_,?_⟩
  · rintro q (rfl|rfl)
    · exact h₁
    exact h₂
  · exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right
      (by linarith only [hδ] : (99:ℝ)/100 ≤ 1-2*δ) (Nat.cast_nonneg _)) hj
  intro j h'
  exact (he j h').1.visits hν hx hℓ hL hH (hr.2.2 j (hJ h')).2.1 (he j h').2

end FPP3
