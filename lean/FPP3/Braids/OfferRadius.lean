module

public import FPP3.Braids.WindowCompetitor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a common window for all possible marked witnesses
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


def OfferRadius (L τ J : ℝ) : Prop :=
  ∀ (ν : ProbabilityMeasure RationalField), MomentLimit ν →
  ∀ (X : RationalField) (ℓ : ℝ) (r t : ℚ) (z : BraidSpace), TypicalField X → 1 ≤ ℓ →
  RegularScale ν X ℓ r t z L →
  ∀ (p : BraidSpace) (D K : ℝ) (Γ : Bool → RationalTrajectory), WitnessPair X ℓ p t z D K Γ →
    D ≤ J*localWidth ν r → K ≤ (τ/16)*localGauge ν r →
  ∀ b s : ℚ, localTime r t b ∈ Icc (-2:ℚ) (-3/4) →
    localTime r t s ∈ Icc (-1/5:ℚ) 0 → |(localTime r t s:ℝ)| ≤ J →
    (∀ i, dist (Γ i b) z ≤ visitBound L 1*localWidth ν r) →
  ∀ (i : Bool) (x : BraidSpace), x ∈ closedBall z (J*localWidth ν r) →
    WindowOffer X ℓ (familyCenter p i) b s (Γ i b) x ((τ/4)*localGauge ν r)

theorem offer_radius (hL : 0 ≤ L₀) (hτ : 0 < τ) :
    ∃ J : ℝ, 0 < J ∧ J ≤ 1 ∧ OfferRadius L₀ τ J := by
  have hR := visitBound_one L₀ le_rfl
  have he : 0 < τ/16 := by positivity
  obtain ⟨δ,hδ,hd⟩ := uniform_price_continuity hL hR he
  obtain ⟨η,hη,hh⟩ := uniform_last_chord hL hR he
  let J := min 1 (min (δ/2) (η/2))
  have hJ : 0 < J := by unfold J; positivity
  have hu : J ≤ 1 := min_le_left _ _
  have hv : 2*J ≤ δ := by linarith only [show J ≤ δ/2 from min_le_of_right_le (min_le_left _ _)]
  have hv' : 2*J ≤ η := by linarith only [show J ≤ η/2 from min_le_of_right_le (min_le_right _ _)]
  refine ⟨J,hJ,hu,?_⟩
  intro ν hν X ℓ r t z hx hℓ hc p D K Γ hw hD hK b s hb hs hs' hg i x hx'
  have hr := hc.choose
  obtain ⟨hr',ht,_⟩ := hc.past hr
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hb' := hc.past_mem (Icc_subset_Icc le_rfl (by norm_num : (-3:ℚ)/4 ≤ 0) hb)
  have hbt : b < t := by
    refine (localTime_strict hr t).lt_iff_lt.mp ?_
    have ht' : localTime r t t = 0 := by simp [localTime]
    rw [ht']
    exact hb.2.trans_lt (by norm_num)
  exact ((hw.1 i).1.window_offer hx hℓ hb'.1.1 hbt ht.2).perturb hr hW
    (hd ν hν X ℓ r t z hx.1 (zero_le_one.trans hℓ) hc) (hh ν hν X ℓ r t z hx.1 hc)
    hb hs hs' ((hw.1 i).2.trans hD) (mem_closedBall.mp hx') (hg i) (hu.trans hR)
    (by linarith only [hv,hJ]) (by linarith only [hv',hJ]) hv hv'
    (by linarith only [hK,mul_pos hτ hQ])

end FPP3
