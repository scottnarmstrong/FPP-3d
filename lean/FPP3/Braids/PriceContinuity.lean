module

public import FPP3.Braids.PastWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform accuracy of both boundary prices in the original coordinates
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


def PriceContinuity (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (r t : ℚ) (z : BraidSpace) (R δ ε : ℝ) : Prop :=
  ∀ s o : ℚ, localTime r t s ∈ Icc (-2:ℚ) 0 → localTime r t o ∈ Icc (-2:ℚ) 0 →
    ∀ x y : BraidSpace, dist x z ≤ R*localWidth ν r → dist y z ≤ R*localWidth ν r →
      arcDuration s o ≤ δ*(r:ℝ) → dist x y ≤ δ*localWidth ν r →
      |departurePrice X s x - departurePrice X o y| ≤ ε*localGauge ν r ∧
      ∀ p : BraidSpace, |arrivalPrice X ℓ p s x - arrivalPrice X ℓ p o y| ≤ ε*localGauge ν r

theorem uniform_price_continuity (hL : 0 ≤ L₀) (hR : 1 ≤ R) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (ν : ProbabilityMeasure RationalField), MomentLimit ν →
      ∀ (X : RationalField) (ℓ : ℝ) (r t : ℚ) (z : BraidSpace), RegularField X → 0 ≤ ℓ →
      RegularScale ν X ℓ r t z L₀ → PriceContinuity ν X ℓ r t z R δ ε := by
  obtain ⟨δ,hδ,hd⟩ := sitePrice_modulus hL (by norm_num : (1:ℝ) ≤ 13) hR hε
  refine ⟨δ,hδ,?_⟩
  intro ν hν X ℓ r t z hx hℓ h s o hs ho x y hx' hy' hs' hv'
  have hr := h.choose
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  obtain ⟨hr',ht,hv,hc,_⟩ := h.past hr
  have hX := (hx.in_local hν hr hr' t z).2.1
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  obtain ⟨hw,h₁⟩ := h.past_mem hs
  obtain ⟨hw',h₂⟩ := h.past_mem ho
  have H (p : BraidSpace) (σ : Bool) := hd ν hν r hr hr' t ht z X hx hX hc ℓ hℓ hv p σ
    _ (localTime_mem hr t hw) _ (localTime_mem hr t hw') h₁ h₂
    (localPoint (localWidth ν r) z x) (localPoint (localWidth ν r) z y)
    (by rwa [localPoint_norm hW,div_le_iff₀ hW])
    (by rwa [localPoint_norm hW,div_le_iff₀ hW])
    (by rwa [localTime_duration hr,div_le_iff₀ hp]) (localPoint_dist_le hW hv' z)
  constructor
  · have hh := H 0 false
    simp only [sitePrice,Bool.false_eq_true,ite_false,localDeparture,worldTime_local hr,
      worldPoint_local hW,← sub_div,abs_div,abs_of_pos hQ] at hh
    exact (div_le_iff₀ hQ).mp hh
  intro p
  have hh := H p true
  simp only [sitePrice,ite_true,localArrival,worldTime_local hr,worldPoint_local hW,
    ← sub_div,abs_div,abs_of_pos hQ] at hh
  exact (div_le_iff₀ hQ).mp hh

end FPP3
