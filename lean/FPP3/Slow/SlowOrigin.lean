module

public import FPP3.Slow.SlowExpectations
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowOriginal
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.OriginMoments
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Origin evaluations on and above the unit scale
-/

public section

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

theorem slow_window_length (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) :
    0 < (u-t)*L j ∧ (u-t)*L j ∈ Icc (c*L j) (d*L j) := by
  have hl := slow_length_pos h j
  exact ⟨mul_pos (hc.trans_le hs.1) hl,mul_le_mul_of_nonneg_right hs.1 hl.le,
    mul_le_mul_of_nonneg_right hs.2 hl.le⟩

theorem slow_window_scale (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) :
    slowScale M j ((u-t)*L j) ≤ max 1 d * slowScale M j (L j) := by
  have hv := slow_window_length h hc hs j
  have hl := slow_length_pos h j
  exact slowScale_dilate h.1 j hv.1 hl (le_max_left _ _)
    (hv.2.2.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) hl.le))

theorem slow_window_width (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) :
    slowWidth M j (L j) ≤ max 1 (1/c) * slowWidth M j ((u-t)*L j) := by
  have hv := slow_window_length h hc hs j
  have hl := slow_length_pos h j
  refine slowWidth_dilate h.1 j hl hv.1 (le_max_left _ _) ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right _ _) hv.1.le)
  rw [one_div,inv_mul_eq_div,le_div_iff₀ hc,mul_comm (L j)]
  exact hv.2.1

theorem slow_window_radius (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (j : ℕ) (hB : 0 < B)
    {p v : Pt 2} (hv : v ∈ fiberBox p (B*slowWidth M j (L j))) :
    dist v p ≤ (√2 * B * max 1 (1/c)) * slowWidth M j ((u-t)*L j) := by
  have hw := slowWidth_pos h.1 j (slow_length_pos h j)
  have he := fiberBox_radius (mul_pos hB hw).le hv
  norm_num only [Nat.cast_ofNat] at he
  rw [← mul_assoc] at he
  rw [mul_assoc (√2*B)]
  exact he.trans (mul_le_mul_of_nonneg_left (slow_window_width h hc hs j) (by positivity))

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
variable {T D : ℝ}

theorem slow_origin_value_eq (h : SlowEnvelope μ (axialError f σ) M L) (htu : t < u) (j : ℕ)
    (ω : WhiteNoiseConfig (Pt 2)) :
    |slowField f σ L M j ω t u 0 0| =
      |passageTime (convolutionDensity f σ ω) (slowPoint L M j t 0) (slowPoint L M j u 0) -
        dist (slowPoint L M j t 0) (slowPoint L M j u 0)| / (slowScale M j (L j)) := by
  have hl := slow_length_pos h j
  rw [slowField,directedCost,abs_div,abs_of_pos (slowScale_pos h.1 j hl),
    slowPoint,slowPoint,braidPoint_axis_dist hl htu]

theorem slowPoint_axis_window (h : SlowEnvelope P F M L)
    (hc : 0 < c) (htu : u-t ∈ Icc c d) (j : ℕ) :
    dist (slowPoint L M j t 0) (slowPoint L M j u 0) ∈ Icc (c*L j) (d*L j) := by
  rw [slowPoint,slowPoint,braidPoint_axis_dist (slow_length_pos h j)
    (sub_pos.mp (hc.trans_le htu.1))]
  exact (slow_window_length h hc htu j).2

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
variable {R : ℝ}

theorem rationalOrigin_slow (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ)
    (i : RationalStep) (ω : WhiteNoiseConfig (Pt 2)) :
    rationalOrigin i (slowRational hf hσ hb L M j ω) =
      slowField f σ L M j ω (stepStart i) (stepEnd i) 0 0 := rfl

theorem slow_rationalOrigin_moment (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (i : RationalStep) (hR : 0 < R) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop,
      Integrable (fun ω => exp (R * |rationalOrigin i (slowRational hf hσ hb L M j ω)|)) μ ∧
      (∫ ω, exp (R * |rationalOrigin i (slowRational hf hσ hb L M j ω)|) ∂μ) ≤ K := by
  have hs := stepSize_pos i
  obtain ⟨K,hK,hh⟩ := slow_canonical_point_moments hμ hrad hf hσ ha hb hX h hs hs hR
  refine ⟨K,hK,?_⟩
  filter_upwards [hh] with j hj
  have hi : stepEnd i-stepStart i ∈ Icc (stepSize i) (stepSize i) := ⟨le_rfl,le_rfl⟩
  simp only [rationalOrigin_slow,slow_origin_value_eq h (step_order i),← mul_div_assoc]
  exact hj _ _ (slowPoint_axis_window h hs hi j)

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {Y : RationalField} {A' : Set RationalField}
attribute [local instance] rational_polish
variable {i : RationalStep} {R : ℝ}

theorem slow_origin_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    OriginMoments ν := by
  intro c d R hc hd hR
  obtain ⟨K,hK,hh⟩ := slow_canonical_point_moments hμ hrad hf hσ ha hb hX h hc hd hR
  refine ⟨K,hK,?_⟩
  intro i hi
  refine slow_rational_nonnegative_expectation hμ hf hσ ha hb hφ hν (origin_exp_continuous i R)
    (fun _ => (exp_pos _).le) ?_
  filter_upwards [hh] with j hj
  simp only [rationalOrigin_slow,slow_origin_value_eq h (step_order i),← mul_div_assoc]
  exact hj _ _ (slowPoint_axis_window h hc hi j)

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
variable {T D : ℝ}

theorem slowRecord_origin_zero (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) (t : ℝ) :
    slowField f σ L M j ω 0 t 0 0 = axialError f σ (t*L j) ω / slowScale M j (L j) := by
  rw [slowField,directedCost,braidPoint_axis,braidPoint_axis,zero_mul,zero_smul,sub_zero]
  rfl

theorem slowRecord_origin_mean (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) (ht : 0 < t) (j : ℕ) :
    0 ≤ ∫ ω, slowField f σ L M j ω 0 t 0 0 ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hl := slow_length_pos h j
  have ht' := mul_pos ht hl
  have he := hX.2 _ ht'.le
  have hm : Integrable (fun ω => passageTime (convolutionDensity f σ ω) 0 ((t*L j) • e₁)) μ :=
    (passage_memLp hμ hf hσ (fun z => ⟨ha.le.trans (hb z).1,(hb z).2⟩) _ _ 1).integrable le_rfl
  simp only [slowRecord_origin_zero,axialError]
  rw [integral_div,integral_sub hm (integrable_const _),integral_const,probReal_univ,one_smul]
  exact div_nonneg (sub_nonneg.mpr he) (slowScale_pos h.1 j hl).le

theorem slowRecord_origin_unit (h : SlowRecords μ (axialError f σ) M L) (j : ℕ) :
    (∫ ω, exp (|slowField f σ L M j ω 0 1 0 0|) ∂μ) = 2 := by
  have hq := slowScale_pos h.1 j (slow_length_pos h.envelope j)
  simp only [slowRecord_origin_zero,one_mul,abs_div,abs_of_pos hq]
  exact (h.2 j).1.2.1

end

end FPP3
