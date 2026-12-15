module

public import FPP3.Braids.RestoredPrices
public import FPP3.Braids.PairedOffer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The part of a low-cost path that takes the band saving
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}


def DepartureRange (X : RationalField) (a b : ℚ) (E : Set BraidSpace) (Λ : ℝ) :=
  ∀ s t : ℚ, a ≤ s → s ≤ t → t ≤ b → ∀ x ∈ E, ∀ y ∈ E,
    |departurePrice X s x - departurePrice X t y| ≤ Λ

def ActiveSegment (Y : RationalField) (w : RationalTrajectory) (a b : ℚ)
    (x y : BraidSpace) (δ η T : ℝ) (s t : ℚ) (D₁ D₂ D₃ : ℝ) :=
  a ≤ s ∧ s ≤ t ∧ t ≤ b ∧ (s:ℝ)-a ≤ δ ∧ (b:ℝ)-t ≤ δ ∧
  dist (w s) x ≤ η ∧ dist (w t) y ≤ η ∧
  ActionLe Y w (Icc 0 s) 0 s D₁ ∧ T ≤ D₂ ∧ ActionLe Y w (Icc t 1) t 1 D₃

theorem priced_ends
    (h : PassageTransfer Y X a b univ C)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (p : BraidSpace)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1)
    (h₁ : ActionLe Y w (Icc 0 s) 0 s D₁)
    (h₃ : ActionLe Y w (Icc t 1) t 1 D₃)
    (he : |departurePrice X s (w s) - departurePrice X t (w t)| ≤ Λ) :
    freeMinimum X ℓ p - 2*C - Λ ≤ D₁ + initialPrice ℓ p w + D₃ := by
  obtain ⟨u,hu,hu'⟩ := h _ _ hs _ _ h₁
  obtain ⟨v,hv,hv'⟩ := h _ _ ht _ _ h₃
  have hl := arrivalPrice_competitor hx.1.2.1 (zero_le_one.trans hℓ) p hs hu'
  have hr := departurePrice_competitor hx.1.2.1 ht hv'
  have hh := freeMinimum_le_through hx.1.1 hx.1.2.1 hx.2 hℓ p (w s)
    ⟨hs,hst.trans ht⟩
  rw [hu.2.1,initialPrice,hu.1] at hl
  rw [hv.1] at hr
  rw [throughPrice] at hh
  rw [initialPrice]
  linarith only [hl,hr,hh,(abs_le.mp he).2]

theorem TunedPath.active
    (h : TunedPath Y E a b x₀ y₀ S₀ H δ η ε ω 0 1 w K)
    (hc : PassageTransfer Y X a b univ C) (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (he : DepartureRange X a b E Λ)
    (hs : V+C < S₀) (hH : V+2*C+Λ ≤ H)
    (hp : K+initialPrice ℓ p₁ w ≤ freeMinimum X ℓ p₁-S₀+V) :
    ∃ i : Bool, ∃ s t D₁ D₂ D₃, D₁+D₂+D₃ ≤ K ∧
      ActiveSegment Y w a b (x₀ i) (y₀ i) δ η (-S₀+ω i-ε) s t D₁ D₂ D₃ := by
  rcases h with hw|⟨s,t,D₁,D₂,D₃,hs',hst,ht,ha,hb,hx',hy',h₁,h₃,hK,hh⟩
  · obtain ⟨v,hv,hv'⟩ := hc _ _ zero_le_one _ _ hw
    have hu := freeMinimum_le_action hx.2 hℓ p₁ hv'
    simp only [initialPrice,hv.1] at hu hp
    linarith only [hu,hp,hs]
  have hl := priced_ends hc hx hℓ p₁ hs' hst ht h₁ h₃
    (he _ _ ha hst hb _ hx' _ hy')
  obtain ⟨hu,hv,i,hi,hj,hc'⟩ := hh (by linarith only [hl,hK,hp,hH])
  exact ⟨i,s,t,D₁,D₂,D₃,hK,ha,hst,hb,hu,hv,hi,hj,h₁,hc',h₃⟩

end FPP3
