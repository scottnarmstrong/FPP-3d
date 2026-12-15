module

public import FPP3.Braids.MeetingTransfer
public import FPP3.Braids.ReturnVisit
public import FPP3.Braids.SeparationTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability forces crossing of old and adjusted arrival paths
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


theorem VisitsStable.cross (h : VisitsStable ν X ℓ p₁ r t z H τ δ)
    (hw : SiteVisit ν X ℓ p₁ r t z H τ w) (hv : SiteVisit ν X ℓ p₁ r t z H τ w')
    (he : (Icc b 1).EqOn w₁ w') (hb : b ≤ worldTime r t (-2/5))
    (hu : worldTime r t (-1/5) ≤ 1) :
    ¬Disjoint (trackGraph (worldTime r t (-2/5)) (worldTime r t (-1/5)) w)
      (trackGraph (worldTime r t (-2/5)) (worldTime r t (-1/5)) w₁) := by
  rw [trackGraph_eqOn (he.mono (Icc_subset_Icc hb hu))]
  exact (h w w' hw hv).2

theorem PairedChange.cross
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H δ η ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hr : 0 < r) (hW : 0 < localWidth ν r)
    (ha : 0 ≤ a) (hab : a < b) (hbs : b < s) (hs : s ≤ 1)
    (hl : -2 ≤ localTime r t a) (hu : localTime r t b ≤ 0)
    (hl' : localTime r t s ∈ Icc (-2:ℚ) 0)
    (hb : b ≤ worldTime r t (-2/5)) (hu' : worldTime r t (-1/5) ≤ s)
    (he : η + dist (Γ (π₀ i') b) z ≤ H₀*localWidth ν r)
    (hv : ε + V ≤ K₀) (hτ : ε + V + 5*ε ≤ τ*localGauge ν r)
    (hτ' : V ≤ τ*localGauge ν r) (hd : dist x z ≤ H₀*localWidth ν r)
    (hf : ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ η ε K₀)
    (hg : VisitsStable ν X ℓ (familyCenter p₁ (π₀ i')) r t z H₀ τ δ₁)
    (h₁ : WindowOffer X ℓ (familyCenter p₁ (π₀ i')) b s (Γ (π₀ i') b) x V)
    (h₂ : WindowOffer X ℓ (familyCenter p₁ (π₀ i')) b s (Γ (π₀ i') b) y V) :
    arrivalPrice X ℓ (familyCenter p₁ (π₀ i')) s y + arrivalPrice Z₁ ℓ (familyCenter p₁ i') s x ≤
    arrivalPrice X ℓ (familyCenter p₁ (π₀ i')) s x + arrivalPrice Z₁ ℓ (familyCenter p₁ i') s y := by
  have hz : TypicalField Z₁ := h.2.2.2.2.1
  have hb' := ha.trans hab.le
  have hs' := hb'.trans hbs.le
  obtain ⟨w,hw,hh⟩ := h₁.arrives hx hℓ hb' hbs hs
  have hc := siteVisit_face (hh.mono hτ') hr hW ⟨hs',hs⟩ hl' (by rwa [hw.1])
  have hk := h.through (i' := i') hℓ ha hab hbs h₂
  rw [add_assoc] at hk
  obtain ⟨w',v,hw',hv',he'⟩ := hf.arrives hz hℓ hr hW ha (hbs.le.trans hs) ⟨hs',hs⟩
    hl hu he hv hτ hk
  have hd' := hg.cross hc hv' he' hb (hu'.trans hs)
  exact crossing_transfer hw hw' hx.1 hz.1 (zero_le_one.trans hℓ) (BandChange.exterior h)
    ((ha.trans_lt hab).trans_le hb) hb hu' hd'

end FPP3
