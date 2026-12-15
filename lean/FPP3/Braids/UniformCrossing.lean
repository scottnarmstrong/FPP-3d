module

public import FPP3.Braids.ShortCrossing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform positive probability of two kinds of confined passage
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

theorem linear_window_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ a : ℚ, (ν : Measure RationalField).real {X | ¬ LinearEnvelope X a (a+1) K} ≤ δ := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ hr
  have he : Tendsto (fun v : ℝ => 5000*exp (-v)) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_def] using
      (Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot).const_mul (5000:ℝ)
  obtain ⟨v,hv,hv'⟩ := ((eventually_ge_atTop (0:ℝ)).and (he.eventually (ge_mem_nhds hδ))).exists
  have hf := interpolationFactor_nonneg hρ hC.le
  refine ⟨interpolationFactor ρ C * (v+32),by positivity,?_⟩
  intro ν hν a
  exact (measureReal_mono (fun _ hx => mt (rational_linear_envelope hρ hC.le hv) hx)).trans
    ((hh ν hν a v hv).trans hv')

theorem probability_after_exclusion {A B D : Set RationalField}
    (h : A ≤ᵐ[(ν : Measure RationalField)] B ∪ D)
    (ha : v ≤ (ν : Measure RationalField).real A)
    (hd : (ν : Measure RationalField).real D ≤ δ) :
    v-δ ≤ (ν : Measure RationalField).real B := by
  have he := (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae h)).trans
    (measureReal_union_le _ _)
  linarith only [ha.trans he,hd]

theorem uniform_short_crossing (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ K δ : ℝ, 0 ≤ K ∧ 0 < δ ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ a b : ℚ, a < b → (b:ℝ)-a ≤ δ →
        1/2 ≤ (ν : Measure RationalField).real (ballCrossing a b 1 K) := by
  obtain ⟨K,hK,hh⟩ := linear_window_tail hρ hr (show 0 < (1:ℝ)/2 by positivity)
  refine ⟨K,min 1 (1/(5*K+1)^2),hK,by positivity,?_⟩
  intro ν hν a b hab ht
  have he : b ≤ a+1 := by
    have hg : (b:ℝ) ≤ a+1 := by linarith only [le_min_iff.mp ht |>.1]
    exact_mod_cast hg
  have hf := (le_div_iff₀ (by positivity)).mp (le_min_iff.mp ht).2
  rw [show (1:ℝ)/2 = 1-1/2 by norm_num]
  refine probability_after_exclusion (A := univ) ?_ (by simp) (hh ν hν a)
  filter_upwards [hν.1] with X hX
  intro _
  by_cases hg : LinearEnvelope X a (a+1) K
  · exact Or.inl (short_origin_crossing hX (hg.restrict le_rfl he) hK hab hf)
  exact Or.inr hg

theorem record_crossing (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ c p B : ℝ, 0 < c ∧ 0 < p ∧ 0 < B ∧
      ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
        p ≤ (ν : Measure RationalField).real (ballCrossing 0 1 B (-c)) := by
  obtain ⟨c,p,hc,hp,hh⟩ := record_negative hρ hr
  obtain ⟨K,hK,hl⟩ := linear_window_tail hρ hr (half_pos hp)
  let B := confinementRadius 1 K 0 (-c)
  have he : 0 < B := by unfold B confinementRadius; positivity
  refine ⟨c,p-p/2,B,hc,by linarith,he,?_⟩
  intro ν hν
  refine probability_after_exclusion ?_ (hh ν hν) (hl ν hν.1 0)
  filter_upwards [hν.1.1] with X hX
  intro hx
  by_cases hg : LinearEnvelope X 0 (0+1) K
  · rw [zero_add] at hg
    have hu : X unitStep (0,0) < -c := hx
    obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX.1 zero_lt_one 0 0 (-c)).mp hu.le
    refine Or.inl ((confinedCrossing_iff hX.2.1 zero_le_one).mpr ⟨w,hw,hw',?_,ha⟩)
    intro i hi
    rw [mem_closedBall,dist_zero_right]
    exact action_confinement hg hK zero_le_one (by norm_num) hi (by simp [hw]) ha
  exact Or.inr hg

end FPP3
