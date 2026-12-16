module

public import FPP3.Scaling.GridRegular
public import FPP3.Braids.OpenClosedPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Passing finitely many grid tests back through weak convergence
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

variable {α ε δ : ℝ}

theorem timeMesh_antitone : Antitone timeMesh := by
  apply antitone_nat_of_succ_le
  intro n
  rw [timeMesh_succ]
  linarith only [timeMesh_pos n]

theorem grid_control_probability
    (hr : ∀ᵐ X ∂(ν : Measure RationalField), RegularField X) (R : ℕ)
    (hα : 0 < α) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ k,
      (ν : Measure RationalField).real {X | ¬ GridControl X R k α B η ε} ≤ δ := by
  let A (n : ℕ) := {X | ∀ k, GridControl X R k α ((n:ℝ)+1) (timeMesh n) ε}ᶜ
  have hm (n) : MeasurableSet (A n) := by
    unfold A
    rw [Set.ofPred_forall]
    exact (MeasurableSet.iInter fun k => (gridControl_open R k hα _ _ _).measurableSet).compl
  have ha : Antitone A := by
    intro m n hmn X hX he
    exact hX (fun k => (he k).mono (by exact_mod_cast Nat.add_le_add_right hmn 1)
      (timeMesh_antitone hmn))
  have hz : (ν : Measure RationalField) (⋂ n, A n) = 0 := by
    refine measure_mono_null (t := {X | ¬ RegularField X}) ?_ (ae_iff.mp hr)
    intro X hX hh
    obtain ⟨n,hn⟩ := grid_control_exhaustion hh R hα hε
    exact (mem_iInter.mp hX n) hn
  have ht := tendsto_measure_iInter_atTop (μ := (ν : Measure RationalField))
    (fun n => (hm n).nullMeasurableSet) ha ⟨0,measure_ne_top _ _⟩
  rw [hz] at ht
  have hh := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp ht
  rw [ENNReal.toReal_zero] at hh
  obtain ⟨n,hn⟩ := (hh.eventually (ge_mem_nhds hδ)).exists
  refine ⟨(n:ℝ)+1,timeMesh n,timeMesh_pos n,fun k => ?_⟩
  refine (show (ν : Measure RationalField).real _ ≤ (ν : Measure RationalField).real (A n) from measureReal_mono ?_).trans hn
  exact fun _ h h' => h (h' k)

theorem grid_control_transfer (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hr : ∀ᵐ X ∂(ν : Measure RationalField), RegularField X) (R : ℕ)
    (hα : 0 < α) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ B η : ℝ, 0 < η ∧ ∀ k, ∀ᶠ j in atTop,
      μ.real {ω | ¬ GridControl (slowRational hf hσ hb L M (φ j) ω) R k α B η ε} ≤ δ := by
  obtain ⟨B,η,hη,hh⟩ := grid_control_probability hr R hα hε (half_pos hδ)
  refine ⟨B,η,hη,?_⟩
  intro k
  have hc : IsClosed {X | ¬ GridControl X R k α B η ε} :=
    (gridControl_open R k hα B η ε).isClosed_compl
  filter_upwards [eventual_closed_bound hν hc (half_pos hδ)] with j hj
  rw [slowLawAt_measure,measureReal_def,
    Measure.map_apply (slowRational_measurable hf hσ ha hb _ _ _) hc.measurableSet] at hj
  exact hj.trans ((add_le_add (hh k) le_rfl).trans_eq (add_halves δ))

end FPP3
