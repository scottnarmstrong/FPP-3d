module

public import FPP3.Braids.EndpointOffer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local slack at a mark from global slack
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


theorem price_div_bound (hQ : 0 < Q) (hc : C+F ≤ D*Q+J+τ₀*Q) :
    C/Q+F/Q ≤ D+J/Q+τ₀ := by
  field_simp
  linarith only [hc]

theorem FreeNear.local_price (hw : FreeNear X ℓ p₀ V w) (hx : TypicalField X)
    (hℓ : 1 ≤ ℓ) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (hV : V ≤ τ₀ * localGauge ν r)
    (hm : TracksIn (localTime r t a) (localTime r t b) B
      (localTrack (localWidth ν r) r t z w)) (D : ℝ) :
    NearPrice (localField ν hr t z X) (localTime r t a) (localTime r t b)
      (endpointPrice (localTime r t a) (localTime r t b)
        (priceSlice ℓ p₀ a b z (localWidth ν r) (localGauge ν r) X))
      B D τ₀ (localTrack (localWidth ν r) r t z w) := by
  obtain ⟨C,hc,h⟩ := hw.faceCost hx hℓ ha hab hb
  have ht := (localTime_strict hr t).monotone hab
  refine ⟨hm,C/localGauge ν r,?_,?_⟩
  · rw [localTrack_action_iff hr hW hQ t z ht,worldTime_local hr,worldTime_local hr,
      div_mul_cancel₀ _ hQ.ne']
    exact hc
  intro v _ d hd
  rw [priceSlice_action hx hℓ,priceSlice_action hx hℓ,worldTrack_local hr hW]
  have hv := worldTrack_action hr hQ ht hd
  rw [worldTime_local hr,worldTime_local hr] at hv
  exact price_div_bound hQ
    (h.trans (add_le_add (faceCost_lower hx hℓ p₀ ha hab hb hv) hV))

noncomputable def testTrack (ν : ProbabilityMeasure RationalField) (r : ℚ) (y : MarkCenter) :=
  localTrack (localWidth ν r) r (centerTime r y) (testPoint ν r y)

theorem FreeNear.test_price (hw : FreeNear X ℓ p₀ V w) (hx : TypicalField X)
    (hℓ : 1 ≤ ℓ) (hy : centerValid r y₀) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (hV : V ≤ τ₀ * localGauge ν r)
    (hm : TracksIn (testStart r y₀) (testStop r y₀) B (testTrack ν r y₀ w)) (D : ℝ) :
    NearPrice (testField ν hr y₀ X) (testStart r y₀) (testStop r y₀)
      (endpointPrice (testStart r y₀) (testStop r y₀) (testPrices ν ℓ p₀ r y₀ X))
      B D τ₀ (testTrack ν r y₀ w) :=
  hw.local_price hx hℓ (le_max_left _ _) (mark_order hr hy).le (min_le_left _ _)
    hr hW hQ hV hm D

end FPP3
