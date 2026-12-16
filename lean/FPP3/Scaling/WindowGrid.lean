module

public import FPP3.Scaling.GridSandwich
public import FPP3.Scaling.SlowChord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# From grid oscillations to all real trips in a window
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {S : TimePoint → TimePoint → ℝ} {X : RationalField} {α B η ε : ℝ} {z z' : RealChord}

theorem window_of_grid (hc : ChordTriangle S) (hg : GridAccess S R k ε)
    (hx : GridControl X R k α B η ε)
    (heq : ∀ i j : ScaleSite R k, GridPair α i j → gridCost X i j = S (gridNode i) (gridNode j))
    (h₁ : 7*timeMesh k ≤ 1) (h₂ : 14*timeMesh k ≤ α) (he : 14*timeMesh k ≤ η/2) :
    WindowControl (fun z => S z.val.1 z.val.2) R (2*α) (B+2*ε) (η/2) (5*ε) := by
  intro z hz
  obtain ⟨⟨i,j,hij,hU⟩,⟨i',j',hij',hL⟩⟩ := grid_sandwich hc hg hz
  have hp := nearby_grid_pair h₁ h₂ hz hij.1 hij.2
  have hp' := nearby_grid_pair h₁ h₂ hz hij'.1 hij'.2
  rw [← heq _ _ hp] at hU
  rw [← heq _ _ hp'] at hL
  constructor
  · rw [abs_le]
    constructor <;> linarith only [hL,hU,(abs_lt.mp (hx i j hp).1).2,
      (abs_lt.mp (hx i' j' hp').1).1]
  intro z' hz' hd
  obtain ⟨u,v,huv,hL'⟩ := (grid_sandwich hc hg hz').2
  have hq := nearby_grid_pair h₁ h₂ hz' huv.1 huv.2
  rw [← heq _ _ hq] at hL'
  obtain ⟨h₃,h₄⟩ := grid_nearby hij huv he hd
  have ho := (abs_lt.mp ((hx u v hq).2 i j hp h₃ h₄)).2
  linarith only [hU,hL',ho]

theorem slow_grid_cost (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (l : ℕ)
    (ω : WhiteNoiseConfig (Pt 2)) (hα : 0 < α) (i j : ScaleSite R k) (hp : GridPair α i j) :
    gridCost (slowRational hf hσ hb L M l ω) i j =
      slowChord f σ L M l ω (gridNode i) (gridNode j) := by
  rw [gridCost,rationalCost_apply _ (hp.order hα),slowRational_apply _ _ _ _ _ _ _ (hp.order hα)]
  rfl

end FPP3
