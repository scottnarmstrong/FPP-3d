module

public import FPP3.Braids.BandChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Perturbing prescribed endpoints with a conditional failure allowance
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


theorem TunedPath.changeEnds (h : TunedPath X E a b x₀ y₀ S₀ H δ η ε ω s t w C)
    (hx : ∀ p, dist (x₀ p) (x₁ p) + η ≤ η') (hy : ∀ p, dist (y₀ p) (y₁ p) + η ≤ η')
    (he : ε ≤ ε') :
    TunedPath X E a b x₁ y₁ S₀ H δ η' ε' ω s t w C := by
  rcases h with hl|⟨l,m,D₁,D₂,D₃,hs,hm,ht,ha,hb,hx',hy',h₁,h₂,h₃,hf⟩
  · exact Or.inl hl
  refine Or.inr ⟨l,m,D₁,D₂,D₃,hs,hm,ht,ha,hb,hx',hy',h₁,h₂,h₃,fun hh => ?_⟩
  obtain ⟨hl,hu,p,hp,hq,hc⟩ := hf hh
  exact ⟨hl,hu,p,by linarith only [dist_triangle (w l) (x₀ p) (x₁ p),hp,hx p],
    by linarith only [dist_triangle (w m) (y₀ p) (y₁ p),hq,hy p],by linarith only [hc,he]⟩

def EndPrices (a b : ℚ) (x₀ y₀ x₁ y₁ : Bool → BraidSpace) (ε : ℝ)
    (Z : RationalField) : Prop :=
  ∀ p, rationalCost Z a b (x₁ p) (y₁ p) ≤ rationalCost Z a b (x₀ p) (y₀ p) + ε

theorem TunedBand.changeEnds (h : TunedBand X Y E a b x₀ y₀ S₀ H δ η ε ω)
    (hx : ∀ p, dist (x₀ p) (x₁ p) + η ≤ η') (hy : ∀ p, dist (y₀ p) (y₁ p) + η ≤ η')
    (he : ε ≤ ε') (hp : EndPrices a b x₀ y₀ x₁ y₁ (ε'-ε) Y) :
    TunedBand X Y E a b x₁ y₁ S₀ H δ η' ε' ω := by
  refine ⟨h.1,h.2.1,h.2.2.1,fun p => ?_,fun s t hst w C hC =>
    (h.2.2.2.2 s t hst w C hC).changeEnds hx hy he⟩
  linarith only [hp p,h.2.2.2.1 p]

theorem BandSuccess.changeEnds [IsFiniteMeasure μ]
    (h : BandSuccess μ p₀ X a b z R t₀ M Q₀ x₀ y₀ S₀ H δ η ε ω)
    (hx : ∀ p, dist (x₀ p) (x₁ p) + η ≤ η') (hy : ∀ p, dist (y₀ p) (y₁ p) + η ≤ η')
    (he : ε ≤ ε')
    (hp : μ.real {Z | ¬ EndPrices a b x₀ y₀ x₁ y₁ (ε'-ε) Z} ≤ p₀/2) :
    BandSuccess μ (p₀/2) X a b z R t₀ M Q₀ x₁ y₁ S₀ H δ η' ε' ω := by
  intro G hG
  let A := {Z | ¬ EndPrices a b x₀ y₀ x₁ y₁ (ε'-ε) Z}
  have hh : p₀ ≤ μ.real (G ∪ A) := by
    refine h _ ?_
    rintro Y Z ⟨hY,ht,hs,hf,hZ,hu⟩
    exact or_iff_not_imp_right.mpr fun hn => hG _ _
      ⟨hY,ht,hs,hf,hZ,hu.changeEnds hx hy he (of_not_not hn)⟩
  linarith only [hh.trans (measureReal_union_le G A),hp]

end FPP3
