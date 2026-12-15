module

public import FPP3.Braids.WindowCompactness
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform tightness of the rescaled laws on compact sets of regular fields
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

theorem scaled_compact (hρ : 0 < ρ) (hr : ρ ≤ 1) {ζ : ℝ≥0∞} (hζ : 0 < ζ) :
    ∃ K : Set RationalField, IsCompact K ∧ (∀ X ∈ K, RegularField X) ∧
      ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
        (ν : Measure RationalField) Kᶜ ≤ ζ := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ hr
  obtain ⟨α,hα,hα'⟩ := ENNReal.exists_pos_sum_of_countable hζ.ne' ℚ
  have he : Tendsto (fun v : ℝ => 5000*exp (-v)) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_def] using
      (Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot).const_mul (5000:ℝ)
  have hg (o : ℚ) : ∃ v : ℝ, 0 ≤ v ∧ 5000*exp (-v) ≤ (α o:ℝ) :=
    ((eventually_ge_atTop _).and (he.eventually (ge_mem_nhds (NNReal.coe_pos.mpr (hα o))))).exists
  choose V hV hv using hg
  let A := {X | RationalComposes X ∧ ∀ o, RationalInterpolation X o ρ C (V o)}
  have hA : UniformWindows A ρ C V := ⟨hρ,hC,hV,fun _ hX => hX⟩
  refine ⟨_,hA.compact,fun _ hX => hA.regular_closure hX,?_⟩
  intro ν hν
  let F (o : ℚ) := {X | ¬ RationalInterpolation X o ρ C (V o)}
  have hf (o : ℚ) : (ν : Measure RationalField) (F o) ≤ (α o:ℝ≥0∞) := by
    have hu := ENNReal.ofReal_le_ofReal ((hh _ hν o (V o) (hV o)).trans (hv o))
    rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _),ENNReal.ofReal_coe_nnreal] at hu
  refine (measure_mono_ae ?_).trans
    ((measure_iUnion_le F).trans ((ENNReal.tsum_le_tsum hf).trans hα'.le))
  filter_upwards [hν.1] with X hX
  intro hn
  by_contra ht
  exact hn (subset_closure (show X ∈ A from
    ⟨hX.1,fun o => of_not_not fun h' => ht (mem_iUnion.mpr ⟨o,h'⟩)⟩))

theorem scaled_subsequence (hρ : 0 < ρ) (hr : ρ ≤ 1) (h : ∀ n : ℕ, ScaledModel (μₙ n) ρ) :
    ∃ (φ : ℕ → ℕ) (μ : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (μₙ ∘ φ) atTop (𝓝 μ) := by
  have hc : IsCompact (closure (range μₙ)) := by
    apply isCompact_closure_of_isTightMeasureSet
    apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
    intro ε hε
    obtain ⟨K,hK,_,hh⟩ := scaled_compact hρ hr hε
    refine ⟨K,hK,?_⟩
    rintro _ ⟨_,⟨j,rfl⟩,rfl⟩
    exact hh _ (h j)
  obtain ⟨μ,_,φ,hφ,hμ⟩ := hc.isSeqCompact (fun j => subset_closure (mem_range_self j))
  exact ⟨φ,μ,hφ,hμ⟩

end FPP3
