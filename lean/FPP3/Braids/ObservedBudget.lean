module

public import FPP3.Braids.FreshBand
public import FPP3.Braids.BandInfo
public import FPP3.Braids.ShellTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Observation of the ordinary price tests in the modified time interval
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


def errorWithin (a b : ℚ) (E : Set BraidSpace) (F : ℚ → ℚ → ℝ) : Set RationalField :=
  {X | ∀ s t : ℚ, a ≤ s → s < t → t ≤ b → ∀ x ∈ E, ∀ y ∈ E,
    |rationalError X s t x y| ≤ F s t}

theorem errorWithin_closed (a b : ℚ) (E : Set BraidSpace) (F : ℚ → ℚ → ℝ) :
    IsClosed (errorWithin a b E F) := by
  refine closed_all fun _ => closed_all fun _ => closed_all fun _ => closed_all fun hst =>
    closed_all fun _ => closed_all fun x => closed_all fun _ => closed_all fun y =>
    closed_all fun _ => ?_
  exact isClosed_le ((rationalCost_continuous hst x y).sub continuous_const).abs continuous_const

theorem errorWithin_band (a b : ℚ) (E : Set BraidSpace) (F : ℚ → ℚ → ℝ) :
    MeasurableSet[bandInfo a b] (errorWithin a b E F) := by
  refine ⟨errorWithin a b E F,(errorWithin_closed _ _ _ _).measurableSet,?_⟩
  have he (X : RationalField) (s t : ℚ) (hs : a ≤ s) (hst : s < t) (ht : t ≤ b)
      (x y : BraidSpace) :
      rationalError (restrictRational a b X) s t x y = rationalError X s t x y := by
    have hu : (a:ℝ) ≤ stepStart (rationalStep s t hst) := by
      change (a:ℝ) ≤ (s:ℝ)
      exact_mod_cast hs
    have hv : stepEnd (rationalStep s t hst) ≤ (b:ℝ) := by
      change (t:ℝ) ≤ (b:ℝ)
      exact_mod_cast ht
    rw [rationalError,rationalError,rationalCost_apply _ hst,rationalCost_apply _ hst,
      restrictRational_eq hu hv]
  ext X
  constructor
  · intro h s t hs hst ht x hx y hy
    rw [← he X s t hs hst ht x y]
    exact h s t hs hst ht x hx y hy
  intro h s t hs hst ht x hx y hy
  rw [he X s t hs hst ht x y]
  exact h s t hs hst ht x hx y hy

theorem freshBand_observed (a b : ℚ) (E : Set BraidSpace) (r : ℚ) (M Q : ℝ) :
    MeasurableSet[bandInfo a b] {X | ¬ FreshBand X a b E r M Q} :=
  (errorWithin_band a b E (fun s t => M * (stepSpan r s t)^((1:ℝ)/10) * Q)).compl

theorem bandPrice_observed (a b : ℚ) (E : Set BraidSpace) (r : ℚ) (P Q : ℝ) :
    MeasurableSet[bandInfo a b] {X | ¬ BandPrice X a b E r P Q} :=
  (errorWithin_band a b E (fun s t => (1+stepSpan r s t)*P*Q)).compl

end FPP3
