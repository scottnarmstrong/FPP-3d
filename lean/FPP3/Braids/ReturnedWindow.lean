module

public import FPP3.Braids.ArrivalIncrement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The tighter stability tolerance confines all adjusted near minimizers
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
variable {R₀ : ℝ}


def WindowMatch (X Y : RationalField) (ℓ : ℝ) (p : BraidSpace) (s : ℚ)
    (z : BraidSpace) (R T : ℝ) (π₀ : Equiv.Perm Bool) : Prop :=
  PairedShift X Y ℓ p s z (closedBall z R) π₀ ∧
  ∀ i, CutWindow Y ℓ (familyCenter p i) s (closedBall z (R/2)) T

theorem PairedChange.window
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H δ η ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hr : 0 < r) (hW : 0 < localWidth ν r)
    (ha : 0 ≤ a) (hab : a < b) (hbs : b ≤ s) (hs : s ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hl : -2 ≤ localTime r t a) (hu : localTime r t b ≤ 0)
    (hl' : localTime r t s ∈ Icc (-2:ℚ) 0)
    (he : ∀ i, η + dist (Γ i b) z ≤ H₀*localWidth ν r)
    (hw : WitnessPair X ℓ p₁ t z D K Γ)
    (hv : ε + K + V ≤ K₀) (hτ : ε + K + V + 5*ε ≤ τ*localGauge ν r)
    (hτ' : K ≤ τ*localGauge ν r) (hd : D ≤ H₀*localWidth ν r)
    (hf : ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ η ε K₀)
    (hg : ∀ i, VisitsStable ν X ℓ (familyCenter p₁ i) r t z H₀ τ δ₂)
    (ho : ∀ i, δ₂*localWidth ν r + dist (Γ i s) z ≤ R₀/2)
    (i : Bool) : CutWindow Z₁ ℓ (familyCenter p₁ i) s (closedBall z (R₀/2)) V := by
  intro w hw'
  have hz : TypicalField Z₁ := h.2.2.2.2.1
  have ha' := (freeNear_iff_action hz.1.1 hz.2 hℓ).mp hw'
  have hh := h.minimum hx hℓ ha hab (hbs.trans hs) hw i
  obtain ⟨v,hv',he'⟩ := hf.visit hr hW ha (hbs.trans hs) hl hu (he (π₀ i)) hv hτ ha'
    (by linarith only [hh])
  have hx' := (hg _).face hv' (hw.visit hW ht hd hτ' _) hr hW hl'
  rw [mem_closedBall,he' ⟨hbs,hs⟩]
  exact (dist_triangle _ _ _).trans ((add_le_add_left hx'.le _).trans (ho _))

end FPP3
