module

public import FPP3.Braids.ContinuumInterpolation
public import FPP3.Braids.NegativeEveryStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All point exponential moments on bounded duration ranges away from zero
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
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

def OriginMoments (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ c d R : ℝ, 0 < c → 0 < d → 0 < R →
    ∃ K : ℝ, 0 < K ∧ ∀ i : RationalStep, stepSize i ∈ Icc c d →
      Integrable (fun X => exp (R * |rationalOrigin i X|)) (ν : Measure RationalField) ∧
      (∫ X, exp (R * |rationalOrigin i X|) ∂(ν : Measure RationalField)) ≤ K

theorem origin_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    OriginMoments ν := by
  intro c d R hc hd hR
  obtain ⟨K,hK,hh⟩ := canonical_point_moments hμ hrad hf hσ ha hb hX h hc hd hR
  refine ⟨K,hK,?_⟩
  intro i hi
  refine rational_nonnegative_expectation hμ hf hσ ha hb hφ hν (origin_exp_continuous i R)
    (fun _ => (exp_pos _).le) ?_
  filter_upwards [hh] with j hj
  simp only [rationalOrigin_record,origin_value_eq h (step_order i),← mul_div_assoc]
  exact hj _ _ (recordPoint_axis_window h hc hi j)

def MomentLimit (ν : ProbabilityMeasure RationalField) : Prop :=
  InterpolatedLimit ν ∧ OriginMoments ν

theorem OriginMoments.integrable (h : OriginMoments ν) (i : RationalStep) (hR : 0 < R) :
    Integrable (fun X => exp (R * |rationalOrigin i X|)) (ν : Measure RationalField) := by
  obtain ⟨_,_,hh⟩ := h _ _ _ (stepSize_pos i) (stepSize_pos i) hR
  exact (hh i ⟨le_rfl,le_rfl⟩).1

theorem OriginMoments.memLp (h : OriginMoments ν) (i : RationalStep) :
    MemLp (rationalOrigin i) 2 (ν : Measure RationalField) :=
  memLp_two_of_absolute_exp (rationalOrigin_continuous i).measurable
    (by simpa only [one_mul] using h.integrable i zero_lt_one)


theorem CriticalLimit.origin_mean (hν : CriticalLimit ν) (i : RationalStep) :
    0 ≤ ∫ X, rationalOrigin i X ∂(ν : Measure RationalField) := by
  let j := rationalStep 0 (i.val.2-i.val.1) (sub_pos.mpr i.property)
  have he : translateStep i.val.1 j = i := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (sub_add_cancel _ _)
  have ht := hν.2.2.2.1 i.val.1 0
  have hh := integral_map (μ := (ν : Measure RationalField)) ht.measurable.aemeasurable
    (rationalOrigin_continuous j).measurable.aestronglyMeasurable
  simp only [ht.map_eq,origin_translate,he] at hh
  exact (hν.2.2.1.2.1 _ (sub_pos.mpr i.property)).trans_eq hh

theorem MomentLimit.origin_variance (hν : MomentLimit ν) (i : RationalStep) :
    0 < variance (rationalOrigin i) (ν : Measure RationalField) := by
  refine lt_of_le_of_ne (variance_nonneg _ _) fun he => ?_
  have h := ae_eq_integral_of_variance_eq_zero (hν.2.memLp i) he.symm
  obtain ⟨c,hc,hp⟩ := negative_origin hν.1.1 i
  have hh : ∀ᵐ X ∂(ν : Measure RationalField), X ∉ belowOrigin i (-c) := by
    filter_upwards [h] with X hX
    intro hx
    have hu := (show rationalOrigin i X < -c from hx).trans (neg_neg_of_pos hc)
    exact hu.not_ge ((hν.1.1.origin_mean i).trans_eq hX.symm)
  rw [ae_iff] at hh
  simp only [not_not] at hh
  exact hp.ne' hh

theorem rational_moment_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      MomentLimit ν := by
  obtain ⟨φ,ν,hφ,hν,hi⟩ := rational_interpolated_limit hμ hrad hf hσ ha hb hX h hf₀ hm
  exact ⟨φ,ν,hφ,hν,hi,origin_moments hμ hrad hf hσ ha hb hX h hφ hν⟩

theorem continuum_moment_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hf₀ : ∀ x, 0 ≤ f x) (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    ∃ ν : ProbabilityMeasure RationalField, MomentLimit ν ∧
      (∀ i, 0 < variance (rationalOrigin i) (ν : Measure RationalField)) ∧
      (∀ i, ∃ c : ℝ, 0 < c ∧ 0 < (ν : Measure RationalField) (belowOrigin i (-c))) ∧
      ∀ e : BraidSpace, ‖e‖ = 1 → ∃ s t : ℝ, 0 < s ∧ s < t ∧
      flatCovariance ν (t • e) < flatCovariance ν (s • e) := by
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨d,hm⟩ := signed_response_order hd
  obtain ⟨u,M,L,hu,hX,h⟩ := continuum_critical_records hW hrad hf hσ ha hb hfail
  obtain ⟨_,ν,_,_,hν⟩ := rational_moment_limit hμ hrad hf (hσ.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hX h hf₀
    (d := d) (fun x y hxy => div_le_div_of_nonneg_right (hm x y hxy) hu.le)
  exact ⟨ν,hν,hν.origin_variance,negative_origin hν.1.1,critical_covariance_drop hν.1.1⟩

end FPP3
