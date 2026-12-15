module

public import FPP3.Braids.FaceTolerance
public import FPP3.Braids.OfferRadius
public import FPP3.Braids.IncomingRestore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The order of choices for exact matching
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
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}


noncomputable def matchExtent (L D₄ : ℝ) := max (visitBound L 1) D₄

noncomputable def matchRange (L D₄ : ℝ) := pastOscillation L (matchExtent L D₄)

def MatchPlan (L σ D₄ M H D δ η ε J τ₁ τ₂ : ℝ) : Prop :=
  0 ≤ L ∧ 0 < σ ∧ 1 ≤ D₄ ∧ 0 ≤ M ∧ 0 < J ∧ J ≤ 1 ∧ OfferRadius L τ₁ J ∧
  0 < τ₁ ∧ τ₁ ≤ 1 ∧ 0 < τ₂ ∧ 0 < ε ∧ 100*ε ≤ τ₁ ∧ 100*ε ≤ τ₂ ∧
  2 + matchRange L D₄ + 2*restoreFactor L M D₄ ≤ H ∧
  2 + matchRange L D₄ + restoreFactor L M D₄ ≤ D ∧
  0 < δ ∧ δ ≤ η ∧ 0 < η ∧ η ≤ 1 ∧ restoreFactor L M D₄*δ^((1:ℝ)/10) ≤ ε ∧
  ∀ (ν : ProbabilityMeasure RationalField), MomentLimit ν →
    ∀ (X : RationalField) (ℓ : ℝ) (r t : ℚ) (z : BraidSpace), RegularField X → 0 ≤ ℓ →
    RegularScale ν X ℓ r t z L →
    PriceContinuity ν X ℓ r t z (visitBound L 1+1) η ε

theorem match_plan (hL : 0 ≤ L₀) (hσ : 0 < σ) (hD : 1 ≤ D₄)
    (hM : 0 ≤ M) (hτ₁ : 0 < τ₁) (hτ₁' : τ₁ ≤ 1) (hτ₂ : 0 < τ₂)
    (hJ : 0 < J) (hJ' : J ≤ 1) (hO : OfferRadius L₀ τ₁ J) :
    ∃ H D δ η ε, 0 ≤ D ∧ 0 < δ ∧ 0 < η ∧ 0 < ε ∧
      MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂ := by
  let ε := min τ₁ τ₂ / 100
  have he : 0 < ε := by unfold ε; positivity
  have he₁ : 100*ε ≤ τ₁ := by unfold ε; linarith only [min_le_left τ₁ τ₂]
  have he₂ : 100*ε ≤ τ₂ := by unfold ε; linarith only [min_le_right τ₁ τ₂]
  have hR : 1 ≤ visitBound L₀ 1+1 := by linarith only [visitBound_one L₀ le_rfl]
  obtain ⟨η,hη,hh⟩ := uniform_price_continuity hL hR he
  let η' := min η 1
  have hη' : 0 < η' := by unfold η'; positivity
  obtain ⟨δ,hδ,hd,_,hc⟩ := face_tolerance he hη' (restoreFactor L₀ M D₄)
  have h₁ : 0 ≤ matchRange L₀ D₄ := abs_nonneg _
  have h₂ := restoreFactor_nonneg hL hM hD
  refine ⟨2+matchRange L₀ D₄+2*restoreFactor L₀ M D₄,
    2+matchRange L₀ D₄+restoreFactor L₀ M D₄,δ,η',ε,by positivity,hδ,hη',he,
    hL,hσ,hD,hM,hJ,hJ',hO,hτ₁,hτ₁',hτ₂,he,he₁,he₂,le_rfl,le_rfl,hδ,hd,hη',
    min_le_right _ _,hc,?_⟩
  intro ν hν X ℓ r t z hx hℓ hs s o hs' ho' x y hx' hy' ht' hd'
  have hr := hs.choose
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp (hs.past hr).1
  exact hh ν hν X ℓ r t z hx hℓ hs s o hs' ho' x y hx' hy'
    (ht'.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hp.le))
    (hd'.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hW.le))

end FPP3
