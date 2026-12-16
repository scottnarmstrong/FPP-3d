module

public import FPP3.Scaling.AxisPowers
public import FPP3.Slow.AxisRadius
public import FPP3.Slow.SlowRecords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An envelope proportional to the fluctuation on an arbitrary length sequence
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

variable {M K c c₀ ρ α β : ℝ} {N : ℕ → ℝ} {A : ℝ → ℝ}

/-- The product of the envelope amplitude and the reference length to
the power ρ is exactly K times the square root of the variance. -/
noncomputable def varianceParameters (A : ℝ → ℝ) (M c ρ K : ℝ) (N : ℕ → ℝ) :
    SlowParameters :=
  (ρ,fun j => K * A (N j) / (N j)^ρ,K * c⁻¹ * A M)

theorem varianceParameters_scale (M c ρ K : ℝ) (A : ℝ → ℝ) {j : ℕ} (hj : 0 < N j) :
    slowScale (varianceParameters A M c ρ K N) j (N j) = K * A (N j) :=
  div_mul_cancel₀ _ (Real.rpow_pos_of_pos hj ρ).ne'

theorem variance_envelope [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hM : 1 ≤ M) (hc : 0 < c) (hc₀ : 0 < c₀) (hρ : 0 < ρ) (hr : ρ ≤ 1/100)
    (hα : ρ < α) (hβ : β ≤ 1/2) (hK : 0 < K) (he : K * c * c₀ = 1)
    (h : AxisPowers A M c α β) (hQ : ∀ t, M ≤ t → c₀ * axisRadius μ f σ t ≤ A t)
    (hN : Tendsto N atTop atTop) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (∀ j, M ≤ N (φ j)) ∧
      SlowEnvelope μ (axialError f σ) (varianceParameters A M c ρ K (N ∘ φ)) (N ∘ φ) := by
  let Q := axisRadius μ f σ
  have hC : ContinuousOn Q (Icc 1 M) :=
    (axisRadius_continuous hf hσ ha hb).mono (fun _ hx => hx.1)
  obtain ⟨B,hB⟩ := (isCompact_Icc.image_of_continuousOn hC).bddAbove
  let D := K * c⁻¹ * A M
  have hA := h.positive le_rfl
  have hp : 0 < D := by unfold D; positivity
  have hlim := (h.amplitude hM hc hK hα).comp hN
  have hlarge (j : ℕ) : ∀ᶠ i in atTop, M ≤ N i ∧
      max B (2 * D * ((j:ℝ) + 1)) ≤ K * A (N i) / (N i)^ρ :=
    (hN.eventually (eventually_ge_atTop M)).and (hlim.eventually (eventually_ge_atTop _))
  obtain ⟨φ,hφ,hj⟩ := extraction_forall_of_eventually hlarge
  let L := N ∘ φ
  have hl (j : ℕ) : 1 ≤ L j := hM.trans (hj j).1
  let P := varianceParameters A M c ρ K L
  have hP : P.Valid := ⟨hρ,hr,hp,fun j => (le_max_right _ _).trans (hj j).2⟩
  refine ⟨φ,hφ,fun j => (hj j).1,hP,fun j => ⟨⟨hl j,?_⟩,?_⟩⟩
  · intro t ht
    refine ((axisRadius_le_iff hf hσ ha hb (zero_le_one.trans ht.1)).mp ?_).2
    rcases le_total M t with hm | hm
    · exact h.past hM hc hc₀ he hα.le hm ht.2 (hQ t hm)
    have h₁ : Q t ≤ B := hB ⟨t,⟨ht.1,hm⟩,rfl⟩
    have h₂ : Q t ≤ slowAmplitude P j := h₁.trans ((le_max_left _ _).trans (hj j).2)
    exact h₂.trans (le_mul_of_one_le_right (slowAmplitude_pos hP j).le
      (Real.one_le_rpow ht.1 hρ.le))
  · rw [varianceParameters_scale M c ρ K A (zero_lt_one.trans_le (hl j))]
    exact h.diffusive hM hc hK hβ (hj j).1

end FPP3
