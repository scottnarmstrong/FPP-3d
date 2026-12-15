module

public import FPP3.Braids.ReturnedMeeting
public import FPP3.Braids.CutPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rigidity of the complete pair of profiles on a common window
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


noncomputable def arrivalIncrement (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (s : ℚ)
    (z x : BraidSpace) := arrivalPrice X ℓ p s x - arrivalPrice X ℓ p s z

def ProfileShift (X Y : RationalField) (ℓ : ℝ) (p q : BraidSpace) (s : ℚ)
    (z : BraidSpace) (E : Set BraidSpace) : Prop :=
  ∀ x ∈ E, arrivalIncrement X ℓ p s z x = arrivalIncrement Y ℓ q s z x

def PairedShift (X Y : RationalField) (ℓ : ℝ) (p : BraidSpace) (s : ℚ)
    (z : BraidSpace) (E : Set BraidSpace) (π₀ : Equiv.Perm Bool) : Prop :=
  ∀ i, ProfileShift X Y ℓ (familyCenter p (π₀ i)) (familyCenter p i) s z E

theorem ProfileShift.match (h : ProfileShift X Y ℓ p₁ q₁ s z E)
    (he : restrictRational s 1 X = restrictRational s 1 Y)
    (hx : CutWindow X ℓ p₁ s E T) (hy : CutWindow Y ℓ q₁ s E T) :
    CutMatch X Y ℓ p₁ q₁ s E T (arrivalPrice Y ℓ q₁ s z-arrivalPrice X ℓ p₁ s z) := by
  refine ⟨he,hx,hy,fun x hx' => ?_⟩
  have hh := h x hx'
  unfold arrivalIncrement at hh
  linarith only [hh]

theorem PairedChange.shift
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H δ η ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hr : 0 < r) (hW : 0 < localWidth ν r)
    (ha : 0 ≤ a) (hab : a < b) (hbs : b < s) (hs : s ≤ 1)
    (hl : -2 ≤ localTime r t a) (hu : localTime r t b ≤ 0)
    (hl' : localTime r t s ∈ Icc (-2:ℚ) 0)
    (hb : b ≤ worldTime r t (-2/5)) (hu' : worldTime r t (-1/5) ≤ s)
    (he : ∀ i, η + dist (Γ i b) z ≤ H₀*localWidth ν r)
    (hv : ε + V ≤ K₀) (hτ : ε + V + 5*ε ≤ τ*localGauge ν r)
    (hτ' : V ≤ τ*localGauge ν r)
    (hz : z ∈ E) (hd : ∀ x ∈ E, dist x z ≤ H₀*localWidth ν r)
    (hf : ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ η ε K₀)
    (hg : ∀ i, VisitsStable ν X ℓ (familyCenter p₁ i) r t z H₀ τ δ₁)
    (ho : ∀ i x, x ∈ E → WindowOffer X ℓ (familyCenter p₁ i) b s (Γ i b) x V) :
    PairedShift X Z₁ ℓ p₁ s z E π₀ := by
  intro i x hx'
  have hu₁ := h.cross (i' := i) hx hℓ hr hW ha hab hbs hs hl hu hl' hb hu' (he _) hv hτ hτ'
    (hd x hx') hf (hg _) (ho _ x hx') (ho _ z hz)
  have hu₂ := h.cross (i' := i) hx hℓ hr hW ha hab hbs hs hl hu hl' hb hu' (he _) hv hτ hτ'
    (hd z hz) hf (hg _) (ho _ z hz) (ho _ x hx')
  unfold arrivalIncrement
  linarith only [hu₁,hu₂]

end FPP3
