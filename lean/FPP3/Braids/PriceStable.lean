module

public import FPP3.Braids.MeetingScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From the chord residual to simultaneous stability and meetings
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


def PriceStable (X : RationalField) (a b : ℚ) (G₀ : BraidPair → ℝ)
    (B D H τ₀ δ ℓ : ℝ) : Prop :=
  ∀ w w', NearPrice X a b (endpointPrice a b G₀) B D τ₀ w →
    NearPrice X a b (endpointPrice a b G₀) B D τ₀ w' →
    ActionLe X w (Icc a b) a b H → ActionLe X w' (Icc a b) a b H →
    (∀ l ∈ Icc a b, dist (w l) (w' l) < δ) ∧ MeetsEvery a b ℓ w w'

theorem priceStable_of_mesh (hab : a < b) (hs : 0 < s) (hL : s ≤ (b:ℝ)-a)
    (hT : (b:ℝ)-a ≤ T) (hB : 0 ≤ B)
    (he : LinearEnvelope X a b K) (hK : 0 ≤ K) (hR : R = actionModulus T K B H)
    (hh : 0 < h) (hs' : 4*(h:ℝ) ≤ s) (hℓ : 2*(h:ℝ) ≤ ℓ) (hd : 2*R*√(2*(h:ℝ)) < δ)
    (hN : b ≤ a+(N:ℚ)*h) (hn : 0 < n)
    (hm : 2*(R+(2*B/s)*√T)*√(T/n) ≤ γ/2)
    (hX : X ∉ clashNet a h N B (H+2*(K*(1+2*B))) γ)
    (hy : X ∉ residualSpread a b G₀ B D τ₀ (γ/2) (timeNet a b n)) :
    PriceStable X a b G₀ B D H τ₀ δ ℓ := by
  intro w z hw hz h₁ h₂
  subst R
  have hr : 0 ≤ actionModulus T K B H := Real.sqrt_nonneg _
  have hu := action_holder he hab.le hK hT hw.1 h₁
  have hv := action_holder he hab.le hK hT hz.1 h₂
  have ha := residual_agreement hab hs hL hT hB hr hn hm hy hw hz hu hv
  have hg := clashNet_meeting hh hN he hK hX hw.1 hz.1 ha h₁ h₂
  have ht : 4*h ≤ b-a := by exact_mod_cast hs'.trans hL
  exact ⟨fun _ hl => (hg.diameter hh.le ht hr hu hv hl).trans_lt hd,hg.mono hℓ⟩

theorem three_errors {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {E A₁ A₂ A₃ : Set Ω}
    (h : ∀ X, X ∉ A₁ → X ∉ A₂ → X ∉ A₃ → X ∉ E)
    (h₁ : P.real A₁ ≤ ε/3) (h₂ : P.real A₂ ≤ ε/3) (h₃ : P.real A₃ ≤ ε/3) :
    P.real E ≤ ε := by
  have he : E ⊆ A₁ ∪ (A₂ ∪ A₃) := by
    intro X hX
    by_contra hh
    simp only [mem_union,not_or] at hh
    exact h X hh.1 hh.2.1 hh.2.2 hX
  refine (measureReal_mono he).trans ((measureReal_union_le _ _).trans ?_)
  linarith only [h₁,h₂,h₃,measureReal_union_le (μ := P) A₂ A₃]

end FPP3
