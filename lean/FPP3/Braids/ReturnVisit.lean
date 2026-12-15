module

public import FPP3.Braids.ReturnLaw
public import FPP3.Braids.StrictRivals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Returning near minimizers and arrival paths through the marked windows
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


theorem WindowOffer.arrives (hw : WindowOffer X ℓ p₁ b s y x V) (hx : TypicalField X)
    (hℓ : 1 ≤ ℓ) (hb : 0 ≤ b) (hs : b < s) (hu : s ≤ 1) :
    ∃ w, Arrives X ℓ p₁ s x w ∧ FreeNear X ℓ p₁ V w := by
  apply through_arrival hx.1 hx.2 hℓ ⟨hb.trans hs.le,hu⟩
  have he := arrivalPrice_chord hx.1.1 hx.1.2.1 (zero_le_one.trans hℓ) p₁ hb hs y x
  unfold WindowOffer arrivalGap at hw
  unfold throughPrice
  linarith only [he,hw]

theorem ReturnLaw.visit (h : ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ η ε K₀)
    (hr : 0 < r) (hW : 0 < localWidth ν r) (ha : 0 ≤ a) (hb : b ≤ 1)
    (hl : -2 ≤ localTime r t a) (hu : localTime r t b ≤ 0)
    (he : η + dist (Γ (π₀ i') b) z ≤ H*localWidth ν r)
    (hv : V ≤ K₀) (hτ : V+5*ε ≤ τ*localGauge ν r)
    (hw : ActionLe Z₁ w (Icc 0 1) 0 1 K)
    (hk : K+initialPrice ℓ (familyCenter p₁ i') w ≤
      freeMinimum X ℓ (familyCenter p₁ i')-S₀+V) :
    ∃ v, SiteVisit ν X ℓ (familyCenter p₁ (π₀ i')) r t z H τ v ∧ (Icc b 1).EqOn w v := by
  obtain ⟨u,ht,hd,hs⟩ := h i' _ hv _ _ hw hk
  have ht' := localTime_mem hr t ht
  exact hs.visit hr hW ⟨ha.trans ht.1,ht.2.trans hb⟩
    ⟨hl.trans ht'.1,ht'.2.trans hu⟩ hτ ((dist_triangle _ _ _).trans
      ((add_le_add_left hd _).trans he))

theorem ReturnLaw.arrives (h : ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ η ε K₀)
    (hz : TypicalField Z₁) (hℓ : 1 ≤ ℓ) (hr : 0 < r) (hW : 0 < localWidth ν r)
    (ha : 0 ≤ a) (hb : b ≤ 1) (hs : s ∈ Icc (0:ℚ) 1)
    (hl : -2 ≤ localTime r t a) (hu : localTime r t b ≤ 0)
    (he : η + dist (Γ (π₀ i') b) z ≤ H*localWidth ν r)
    (hv : V ≤ K₀) (hτ : V+5*ε ≤ τ*localGauge ν r)
    (hk : throughPrice Z₁ ℓ (familyCenter p₁ i') s x ≤
      freeMinimum X ℓ (familyCenter p₁ i')-S₀+V) :
    ∃ w v, Arrives Z₁ ℓ (familyCenter p₁ i') s x w ∧
      SiteVisit ν X ℓ (familyCenter p₁ (π₀ i')) r t z H τ v ∧ (Icc b 1).EqOn w v := by
  obtain ⟨u,hu'⟩ := arrivalPrice_witness hz.1.1 hz.1.2.1 (zero_le_one.trans hℓ)
    (familyCenter p₁ i') x hs.1
  obtain ⟨v,hv'⟩ := departurePrice_witness hz.1.1 hz.1.2.1 x hs.2
  have hd := hu'.join hv' hz.1.1 hs
  obtain ⟨v',h₁,h₂⟩ := h.visit hr hW ha hb hl hu he hv hτ hd
    (by rw [sub_add_cancel]; exact hk)
  exact ⟨_,v',hu'.splice hs.1 v,h₁,h₂⟩

end FPP3
