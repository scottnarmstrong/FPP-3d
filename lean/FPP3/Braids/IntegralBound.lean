module

public import FPP3.Braids.ScaledCellTail
public import IsotropicVariance.Infra.Os.Tail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integral estimates for nonnegative observables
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U V : Ω → ℝ}

def IntegralBound (P : Measure Ω) (U : Ω → ℝ) (K : ℝ) : Prop :=
  Integrable U P ∧ (∫ ω, U ω ∂P) ≤ K

theorem IntegralBound.from_lintegral (hm : Measurable U) (hu : ∀ ω, 0 ≤ U ω)
    (hK : 0 ≤ K) (hh : (∫⁻ ω, ENNReal.ofReal (U ω) ∂P) ≤ ENNReal.ofReal K) :
    IntegralBound P U K := by
  have he : 0 ≤ᵐ[P] U := ae_of_all _ hu
  have hm' := hm.aestronglyMeasurable (μ := P)
  exact ⟨⟨hm',(hasFiniteIntegral_iff_ofReal he).mpr (hh.trans_lt ENNReal.ofReal_lt_top)⟩,
    (integral_eq_lintegral_of_nonneg_ae he hm').trans_le
      (ENNReal.toReal_le_of_le_ofReal hK hh)⟩

theorem IntegralBound.mono (h : IntegralBound P U K) (hm : Measurable V) (hv : ∀ ω, 0 ≤ V ω)
    (he : V ≤ᵐ[P] U) : IntegralBound P V K := by
  have hi := h.1.mono' hm.aestronglyMeasurable
    (he.mono fun ω hω => (Real.norm_of_nonneg (hv ω)).trans_le hω)
  exact ⟨hi,(integral_mono_ae hi h.1 he).trans h.2⟩

theorem IntegralBound.enlarge (h : IntegralBound P U K) (he : K ≤ B) :
    IntegralBound P U B :=
  ⟨h.1,h.2.trans he⟩

theorem IntegralBound.mul_left (h : IntegralBound P U K) (hB : 0 ≤ B) :
    IntegralBound P (fun ω => B * U ω) (B*K) :=
  ⟨h.1.const_mul _,(integral_const_mul _ _).trans_le (mul_le_mul_of_nonneg_left h.2 hB)⟩

theorem IntegralBound.add (h : IntegralBound P U K) (h' : IntegralBound P V B) :
    IntegralBound P (fun ω => U ω + V ω) (K+B) :=
  ⟨h.1.add h'.1,(integral_add h.1 h'.1).trans_le (add_le_add h.2 h'.2)⟩

theorem IntegralBound.tsum {I : Type*} [Countable I]
    {F : I → Ω → ℝ} {M : I → ℝ}
    (hu : ∀ i ω, 0 ≤ F i ω) (h : ∀ i, IntegralBound P (F i) (M i))
    (hs : Summable M) (hm : Measurable V) (hv : ∀ ω, 0 ≤ V ω)
    (he : ∀ᵐ ω ∂P, ∃ i, V ω ≤ F i ω) :
    IntegralBound P V (∑' i, M i) := by
  have hh (i : I) := (integral_nonneg (μ := P) (hu i)).trans (h i).2
  refine IntegralBound.from_lintegral hm hv (tsum_nonneg hh) ?_
  calc
    _ ≤ ∫⁻ ω, ∑' i, ENNReal.ofReal (F i ω) ∂P := by
      refine lintegral_mono_ae ?_
      filter_upwards [he] with ω hω
      obtain ⟨i,hi⟩ := hω
      exact (ENNReal.ofReal_le_ofReal hi).trans (ENNReal.le_tsum (f := fun j => ENNReal.ofReal (F j ω)) i)
    _ = ∑' i, ∫⁻ ω, ENNReal.ofReal (F i ω) ∂P :=
      lintegral_tsum (fun i => (h i).1.aemeasurable.ennreal_ofReal)
    _ ≤ ∑' i, ENNReal.ofReal (M i) := by
      apply ENNReal.tsum_le_tsum
      intro i
      rw [← ofReal_integral_eq_lintegral_ofReal (h i).1 (ae_of_all _ (hu i))]
      exact ENNReal.ofReal_le_ofReal (h i).2
    _ = _ := (ENNReal.ofReal_tsum_of_nonneg hh hs).symm

end FPP3
