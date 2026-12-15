module

public import FPP3.Braids.DenseTrials
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed site observable admits a series of conditional trials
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}


def TrialSeries {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (f g : Ω → ℝ)
    (n N d : ℕ) (u q e : ℝ) :=
  Integrable f μ ∧ Integrable g μ ∧ (∀ x, |f x| ≤ g x) ∧ 0 ≤ e ∧
  ∃ (I : Finset ℕ) (P Q : ℕ → Fin N → Ω → ℝ) (D : Set Ω), I ⊆ Finset.range (n+1) ∧
    MeasurableSet D ∧ (∫ x in D, g x ∂μ) ≤ e ∧
    (∀ k ∈ I, ∀ i, WeightedTrial μ f g e (EarlierWeights P Q I d k) (P k i) (Q k i)) ∧
    ∀ᵐ x ∂μ, x ∉ D → 0 < g x → DenseTrials I n u q Q x

theorem TrialSeries.mono {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {f g : Ω → ℝ} (h : TrialSeries μ f g n N Pₐ u v K) (he : K ≤ D) :
    TrialSeries μ f g n N Pₐ u v D := by
  obtain ⟨hf,hg,ha,hk,I,P,Q,F,hI,hF,hc,ht,hd⟩ := h
  exact ⟨hf,hg,ha,hk.trans he,I,P,Q,F,hI,hF,hc.trans he,fun k h i =>
    (ht k h i).mono he (fun _ _ h => h),hd⟩

theorem DecisionPlan.series (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hr : CoarseRows ν n α β K S S')
    (hg : ∀ k ∈ S, DecisionRoom ν n ℓ d B L₀ D₄ J ε (S' k))
    (hB : 0 ≤ B) (hd : 0 ≤ d) (hw : Measurable P₃) (hw' : Measurable P₄)
    (hU : MeasurableSet U') (hV : MeasurableSet V')
    (hh : ∀ X, X ∉ U' → MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X)
    (hv : ∀ X, X ∉ V' → 0 < meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X →
      DecisionMesh ν n S S' N C Z L₀ σ D₄ M H D δ η ε p₀ X ∧
      SiteInput ν n S S' ℓ p₁ L₀ (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8) d B o₀ X)
    (hUV : U' ⊆ V') :
    TrialSeries (ν : Measure RationalField) (meshSigned ν n ℓ p₁ e₀ d B P₃ P₄ o₀)
      (meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀) n N Pₐ (K/2) ((p₀/2)^2)
      ((∫ X in V', meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X ∂(ν : Measure RationalField)) +
        2*massCeiling n d B*(ν : Measure RationalField).real U') := by
  have hc := massCeiling_nonneg hd hB n
  have he (X : RationalField) := (meshMass_bound hd hB ℓ p₁ e₀ P₃ P₄ o₀ X).1
  have hi := meshMass_integrable hw hw' hd hB ℓ p₁ e₀ o₀
  have hm : 0 ≤ ∫ X in V', meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X ∂(ν : Measure RationalField) :=
    integral_nonneg fun X => (abs_nonneg _).trans (he X)
  have hn := mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hc)
    (measureReal_nonneg (μ:=(ν : Measure RationalField)) (s:=U'))
  refine ⟨hi.1,hi.2,he,add_nonneg hm hn,decisionRows S S' (meshSiteTime o₀),
    swapWeight (N:=N) ν C Z ℓ p₁ (meshSiteTime o₀) (meshSitePoint o₀) D₄ J ε m S',
    copyWeight (N:=N) ν C Z ℓ p₁ (meshSiteTime o₀) (meshSitePoint o₀) D₄ J ε m S',V',hr.bounded _,hV,
    le_add_of_nonneg_right hn,?_,?_⟩
  · intro k hk i
    refine DecisionSpacing.trial h.2.2.2.2.2.2 hν hB hd hw hw' hU hV hh ?_ hUV
      (fun j hj => (hr.2.2 j (Finset.mem_filter.mp hj).1).2.1) hk
      (h.scale hν hℓ hr hg hk) i
    intro X hx hx' j
    apply (hv X hx hx').2.2.2.1
    cases j <;> simp [familyCenter]
  filter_upwards [h.dense hν hℓ hr hg hB o₀ p₁] with X hx hX hp
  exact hx (hv X hX hp).1 (hv X hX hp).2

end FPP3
