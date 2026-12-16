module

public import FPP3.Slow.SlowCellScale
public import FPP3.Slow.SlowExpectations
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.LimitCell
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cell moments on the original sequence and in the limit
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem slow_cells (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C*s^(slowIndex M)) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
          |slowMetricError f σ L M j ω t u x y| ≤ U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (slowAmplitude M j) (slowIndex M) (L j) :=
    profileScale_canonical hμ hrad hf hσ ha hb (slowAmplitude_pos h.1 j) (h.2 j).1
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact slow_cell_estimate h hb' (fun _ _ => (hb _).2) hn hp

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}

theorem slow_cell_correction (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C*s^(slowIndex M)) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
          |fieldCorrection (slowField f σ L M j ω) t u x y| ≤ U ω := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_cells hμ hrad hf hσ ha hb hX h
  refine ⟨C+1,by positivity,?_⟩
  intro s hs hs' B
  have hp := rpow_pos_of_pos hs (slowIndex M)
  have he := mul_pos hp (log_pos (by norm_num : (1:ℝ) < 2))
  filter_upwards [hh s hs hs' B,slow_correction h hs (B+s^((2:ℝ)/3)) he f σ] with j hj hk
  intro t u p q htu hp' hq'
  obtain ⟨U,hU,hU',hv⟩ := hj t u p q htu hp' hq'
  have hz : IsOs μ 1 (s^(slowIndex M)) (fun _ => s^(slowIndex M)*log 2) :=
    isOs_const hp le_rfl
  have hz' := isOs_add hU hz (mul_pos hC hp) hp
  rw [← add_one_mul] at hz'
  refine ⟨_,hz',(fun ω => add_nonneg (hU' ω) he.le),?_⟩
  intro ω x y hx hy
  have hx' : ‖x‖ ≤ B+s^((2:ℝ)/3) := by
    linarith only [norm_sub_norm_le x p,hp',show ‖x-p‖ ≤ s^((2:ℝ)/3) by rwa [← dist_eq_norm]]
  have hy' : ‖y‖ ≤ B+s^((2:ℝ)/3) := by
    linarith only [norm_sub_norm_le y q,hq',show ‖y-q‖ ≤ s^((2:ℝ)/3) by rwa [← dist_eq_norm]]
  have h₁ := (abs_le.mp (hk t u x y htu.1 hx' hy' ω))
  have h₂ := (abs_le.mp (hv ω x y hx hy))
  exact abs_le.mpr ⟨by linarith only [h₁.1,h₂.1],by linarith only [h₁.2,h₂.2]⟩

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

theorem cellMaximum_slow (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L) :
    ∃ C : ℝ, 0 < C ∧ ∀ i : RationalStep, stepSize i ≤ 1 → ∀ p q : BraidSpace,
      ∀ᶠ j in atTop, IsOs μ 1 (C*(stepSize i)^(slowIndex M))
        (fun ω => cellMaximum i p q ((stepSize i)^((2:ℝ)/3)) (slowRational hf hσ hb L M j ω)) := by
  obtain ⟨C,hC,hh⟩ := slow_cell_correction hμ hrad hf hσ ha hb hX h
  refine ⟨C,hC,?_⟩
  intro i hi p q
  have hs := stepSize_pos i
  have hu : stepEnd i-stepStart i ∈ Icc (stepSize i) (2*stepSize i) :=
    ⟨le_rfl,show stepSize i ≤ 2*stepSize i by linarith only [hs]⟩
  filter_upwards [hh (stepSize i) hs hi (max ‖p‖ ‖q‖)] with j hj
  obtain ⟨U,hU,_,hk⟩ := hj _ _ p q hu (le_max_left _ _) (le_max_right _ _)
  have he := cellMaximum_continuous i p q ((stepSize i)^((2:ℝ)/3))
  refine hU.mono zero_le_one (by positivity)
    (he.measurable.comp (slowRational_measurable hf hσ ha hb L M j)).aemeasurable (ae_of_all _ ?_)
  intro ω
  exact cellMaximum_le (by positivity) (hk ω)

def SlowCellMoments (ν : ProbabilityMeasure RationalField) (χ : ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ i : RationalStep, stepSize i ≤ 1 → ∀ p q : BraidSpace,
    IsOs (ν : Measure RationalField) 1 (C*(stepSize i)^χ) (cellMaximum i p q ((stepSize i)^((2:ℝ)/3)))

theorem slow_rational_cell_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    SlowCellMoments ν (slowIndex M) := by
  obtain ⟨C,hC,hh⟩ := cellMaximum_slow hμ hrad hf hσ ha hb hX h
  exact ⟨C,hC,fun i hi p q => slow_rational_isOs hμ hf hσ ha hb hφ hν
    (cellMaximum_continuous i p q _) (hh i hi p q)⟩

end

end FPP3
