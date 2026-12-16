module

public import FPP3.Scaling.ScaleWindows
public import FPP3.Scaling.WindowFamily
public import FPP3.Braids.FailureSeries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Tightness of variance-normalized fields over a half-line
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

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {ρ : ℝ}

/-- The compact set controls all large real scales. No modulus at the
time diagonal is required in the topology on RealField. -/
theorem all_scales_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hα : ρ < α) (hβ : β ≤ 1/2)
    (hK : 0 < K) (he : K * c * c₀ = 1)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t) :
    IsTightMeasureSet {p | ∃ n : ℝ, T ≤ n ∧
      p = (realFluctuationLaw hμ hf hσ ha hb n : Measure RealField)} := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ζ hζ
  obtain ⟨p,hp,hp'⟩ := ENNReal.exists_pos_sum_of_countable hζ.ne' ℕ
  have hp₀ (m) : (0:ℝ) < p m := by exact_mod_cast hp m
  choose B η hη hh using fun m =>
    scale_windows hμ hrad hf hσ ha hb hX hf₀ hm hT hc hc₀ hρ hr hα hβ hK he h hQ
      m (timeMesh_pos m) (timeMesh_pos m) (hp₀ m)
  have hc' := (windowFamily_compact B hη).image (fieldUnits_continuous K)
  refine ⟨_,hc',?_⟩
  rintro _ ⟨n,hn,rfl⟩
  change μ.map (realFluctuationField μ hf hσ hb n) _ ≤ ζ
  rw [Measure.map_apply (realFluctuationField_measurable hf hσ ha hb n)
    hc'.isClosed.measurableSet.compl]
  refine failure_series ?_ (fun m => hh m n hn) hp'
  intro ω hω
  by_contra hn'
  apply hω
  let Q := K * axisFluctuation μ id f σ n
  refine ⟨scaleField hf hσ hb n Q ω,subset_closure ?_,?_⟩
  · exact fun m => of_not_not fun h' => hn' (mem_iUnion.mpr ⟨m,h'⟩)
  · apply full_field_units (L := fun _ => n) (M := (0,fun _ => Q,1)) (j := 0)
      hf hσ hb hK _ ω
    simp only [slowScale,slowAmplitude,slowIndex,Real.rpow_zero,mul_one,Q]

theorem real_law_subsequence (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (htight :
      IsTightMeasureSet {p | ∃ n : ℝ, T ≤ n ∧
        p = (realFluctuationLaw hμ hf hσ ha hb n : Measure RealField)})
    (hL : Tendsto L atTop atTop) :
    ∃ (τ : ℕ → ℕ) (Q : ProbabilityMeasure RealField), StrictMono τ ∧
      Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L (τ j))) atTop (𝓝 Q) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨N,hN⟩ := eventually_atTop.mp (hL.eventually (eventually_ge_atTop T))
  have hs : IsTightMeasureSet (range fun j =>
      μ.map (realFluctuationField μ hf hσ hb (L (j+N)))) := by
    refine htight.subset ?_
    rintro _ ⟨j,rfl⟩
    exact ⟨L (j+N),hN _ (Nat.le_add_left _ _),rfl⟩
  obtain ⟨τ,Q,hτ,hQ⟩ := tight_law_subsequence
    (fun j => realFluctuationField_measurable hf hσ ha hb (L (j+N))) hs
  exact ⟨fun j => τ j + N,Q,fun i j h => Nat.add_lt_add_right (hτ h) N,hQ⟩

end FPP3
