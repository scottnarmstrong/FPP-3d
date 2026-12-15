module

public import FPP3.Braids.PathTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform linear envelopes on a window of fixed finite duration
-/

public section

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
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {k₀ k₁ k₂ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ}
variable {D₀ : Fin N → ℝ} {p₀ : ℚ → ℝ}

theorem linearEnvelope_closed (a b : ℚ) (K : ℝ) :
    IsClosed {X | LinearEnvelope X a b K} := by
  unfold LinearEnvelope
  refine closed_all fun _ => closed_all fun _ => closed_all fun _ => closed_all fun hst =>
    closed_all fun _ => closed_all fun x => closed_all fun y => ?_
  exact isClosed_le ((rationalCost_continuous hst x y).sub continuous_const).abs continuous_const

theorem linear_envelope_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) (hδ : 0 < δ) (n : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ a : ℚ, (ν : Measure RationalField).real {X | ¬ LinearEnvelope X a (a+n) K} ≤ δ := by
  induction n generalizing δ with
  | zero =>
    refine ⟨0,le_rfl,?_⟩
    intro ν _ a
    have he : {X | ¬ LinearEnvelope X a (a+(0:ℕ)) 0} = ∅ := by
      refine eq_empty_of_forall_notMem fun X hx => hx ?_
      intro s t hs hst ht
      rw [Nat.cast_zero,add_zero] at ht
      exact (hst.not_ge (ht.trans hs)).elim
    rw [he,measureReal_empty]
    exact hδ.le
  | succ n ih =>
    obtain ⟨K,hK,hl⟩ := ih (half_pos hδ)
    obtain ⟨L,hL,hu⟩ := linear_window_tail hρ hr (half_pos hδ)
    let M := max K L
    have hm : 0 ≤ M := hK.trans (le_max_left _ _)
    refine ⟨6*M+2*((n:ℝ)+1)*M^2,by positivity,?_⟩
    intro ν hν a
    have hh := failure_pair (hl ν hν a) (hu ν hν (a+n))
    rw [add_halves] at hh
    rw [Nat.cast_succ,← add_assoc]
    refine le_trans ?_ hh
    refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
    filter_upwards [hν.1] with X hX
    intro hx he
    have ht : ((a + n + 1:ℚ):ℝ) - (a:ℝ) ≤ (n:ℝ)+1 := by push_cast; linarith
    exact hx (join_envelopes hX.1 hm ht (by positivity)
      (he.1.enlarge (le_max_left K L)) (he.2.enlarge (le_max_right K L)))

theorem block_envelope_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ a b : ℚ, (b:ℝ)-a ≤ 4 → ∀ p : BraidSpace,
        (ν : Measure RationalField).real {X | ¬ LinearEnvelope (translateRational 0 p X) a b K} ≤ δ := by
  obtain ⟨K,hK,hh⟩ := linear_envelope_tail hρ hr hδ 4
  refine ⟨K,hK,?_⟩
  intro ν hν a b ht p
  have he : b ≤ a+(4:ℕ) := by
    exact_mod_cast (show (b:ℝ) ≤ a+4 by linarith)
  refine (measureReal_mono ?_).trans (preserving_failure (hν.2.1 0 p)
    (linearEnvelope_closed _ _ _).measurableSet (hh ν hν a))
  exact fun _ hx hf => hx (hf.restrict le_rfl he)

end FPP3
