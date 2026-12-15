module

public import FPP3.Braids.PaddedWeights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lower bound for the sum of the averaged copy weights
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}


omit [MeasurableSpace Ω] in
theorem DenseTrials.sum (h : DenseTrials I n u q Q' x) (hN : 0 < N)
    (hI : I ⊆ Finset.range (n+1)) (hq : 0 ≤ q)
    (hh : ∀ k ∈ I, ∀ i, 0 ≤ Q' k i x) (hp : ∀ k, 0 ≤ paddedWeight I Q' k x) :
    (u*q/(N:ℝ))*(n:ℝ) ≤ ∑ k ∈ Finset.range (n+1), paddedWeight I Q' k x := by
  obtain ⟨J,hJ,hj,he⟩ := h
  have hs : ∑ _k ∈ J, q/(N:ℝ) ≤ ∑ k ∈ J, paddedWeight I Q' k x := by
    refine Finset.sum_le_sum fun k hk => ?_
    rw [paddedWeight,ite_eq_left (hJ hk)]
    exact trialAverage_lower hN (hh k (hJ hk)) (he k hk)
  refine le_trans ?_ (hs.trans (Finset.sum_le_sum_of_subset_of_nonneg (hJ.trans hI)
    fun k _ _ => hp k))
  rw [Finset.sum_const,nsmul_eq_mul]
  exact (le_of_eq (by ring : u*q/(N:ℝ)*(n:ℝ) = u*(n:ℝ)*(q/(N:ℝ)))).trans
    (mul_le_mul_of_nonneg_right hj (by positivity))

def DelayedTrials {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (f g : Ω → ℝ)
    (n d : ℕ) (ρ e : ℝ) :=
  Integrable f μ ∧ Integrable g μ ∧ (∀ x, |f x| ≤ g x) ∧ 0 ≤ e ∧
  ∃ (P Q : ℕ → Ω → ℝ) (D : Set Ω), MeasurableSet D ∧ (∫ x in D, g x ∂μ) ≤ e ∧
    (∀ k, WeightedTrial μ f g e (PastWeights P Q (k-d)) (P k) (Q k)) ∧
    ∀ᵐ x ∂μ, x ∉ D → 0 < g x → ρ*(n:ℝ) ≤ ∑ k ∈ Finset.range (n+1), Q k x

theorem TrialSeries.delay (h : TrialSeries μ f g n N d u q e) (hN : 0 < N) (hq : 0 ≤ q) :
    DelayedTrials μ f g n d (u*q/(N:ℝ)) e := by
  obtain ⟨hf,hg,ha,he,I,P,Q,D,hI,hD,hc,ht,hd⟩ := h
  have hh := padded_trial hN hf hg he ht
  refine ⟨hf,hg,ha,he,paddedWeight I P,paddedWeight I Q,D,hD,hc,hh,?_⟩
  filter_upwards [hd] with x hx hX hp
  exact (hx hX hp).sum hN hI hq (fun k hk i => ((ht k hk i).2.2.2.1 x).1)
    (fun k => ((hh k).2.2.2.1 x).1)

end FPP3
