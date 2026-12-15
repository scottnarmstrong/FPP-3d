module

public import FPP3.Braids.TrialSeries
public import FPP3.Braids.SiteCostSum
public import FPP3.Braids.MeshWinnerTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging trial errors only at occupied sites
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}


theorem trial_exception_cost {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {g : Ω → ℝ} {D A U : Set Ω}
    (hi : Integrable g μ) (hc : 0 ≤ M) (hg : ∀ x, g x ≤ M) (hn : ∀ x, 0 ≤ g x)
    (hD : MeasurableSet D) (hA : MeasurableSet A) (hU : MeasurableSet U)
    (ha : μ.real A ≤ 3*u) (hu : μ.real U ≤ u) :
    (∫ x in D ∪ (A ∪ U), g x ∂μ) + 2*M*μ.real U ≤ (∫ x in D, g x ∂μ) + 6*M*u := by
  have hh : ∫ x in D ∪ (A ∪ U), g x ∂μ ≤ (∫ x in D, g x ∂μ) + ∫ x in A ∪ U, g x ∂μ := by
    have h := hA.union hU
    rw [← integral_indicator (hD.union h),← integral_indicator hD,← integral_indicator h,
      ← integral_add (hi.indicator hD) (hi.indicator h)]
    refine integral_mono (hi.indicator (hD.union h)) ((hi.indicator hD).add (hi.indicator h)) ?_
    intro x
    by_cases hd : x ∈ D <;> by_cases he : x ∈ A ∪ U <;> simp [hd,he,hn]
  have he : ∫ x in A ∪ U, g x ∂μ ≤ M * (3*u+u) :=
    (weighted_event_cost hi hc hg (hA.union hU) (fun _ hx _ => hx)).trans
      (mul_le_mul_of_nonneg_left ((measureReal_union_le _ _).trans (add_le_add ha hu)) hc)
  linarith only [hh,he,mul_le_mul_of_nonneg_left hu hc]

theorem DecisionPlan.occupied (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hB : 0 ≤ B) (hd : 0 ≤ d) (hw : Measurable P₃) (hw' : Measurable P₄)
    (hA : MeasurableSet A) (hV : MeasurableSet V')
    (hv : (ν : Measure RationalField).real V' ≤ 3*(dyadicSize n)^16)
    (hV' : ∀ X, X ∉ V' → DecisionMesh ν n S S' N C Z L₀ σ D₄ M H D δ η ε p₀ X)
    (hx : ∀ X, X ∉ A → 0 < meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X →
      SiteInput ν n S S' ℓ p₁ L₀ (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8) d B o₀ X)
    (hu : ∃ U, MeasurableSet U ∧ (ν : Measure RationalField).real U ≤ (dyadicSize n)^(16:ℝ) ∧
      ∀ X, X ∉ U → MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X) :
    TrialSeries (ν : Measure RationalField) (meshSigned ν n ℓ p₁ e₀ d B P₃ P₄ o₀)
      (meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀) n N Pₐ (K/2) ((p₀/2)^2)
      ((∫ X in A, meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X ∂(ν : Measure RationalField)) +
        6*massCeiling n d B*(dyadicSize n)^16) := by
  obtain ⟨U,hU,hu,hh⟩ := hu
  rw [Real.rpow_ofNat] at hu
  have he (X : RationalField) := meshMass_bound hd hB ℓ p₁ e₀ P₃ P₄ o₀ X
  have hi := meshMass_integrable hw hw' hd hB ℓ p₁ e₀ o₀
  refine TrialSeries.mono (h.series hν hℓ hr hg hB hd hw hw' hU (hA.union (hV.union hU))
    hh ?_ (fun _ hy => .inr (.inr hy))) ?_
  swap
  · exact trial_exception_cost hi.2 (massCeiling_nonneg hd hB n) (fun x => (he x).2)
      (fun x => (abs_nonneg _).trans (he x).1) hA hV hU hv hu
  exact fun X hX hp =>
    ⟨hV' X (fun h => hX (.inr (.inl h))),hx X (fun h => hX (.inl h)) hp⟩

end FPP3
