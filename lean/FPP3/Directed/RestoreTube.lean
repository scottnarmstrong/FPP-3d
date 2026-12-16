module

public import FPP3.Directed.VarianceTube
public import FPP3.Scaling.CommonLimits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Restoring the original metric in the transverse upper bound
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

variable {C δ u : ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {W : Ω → WhiteNoiseConfig (Pt 2)}

theorem AxisTube.restrict {D : ℝ} (h : AxisTube P W f σ n δ C)
    (hd : D ≤ δ) : AxisTube P W f σ n D C := by
  obtain ⟨U,hU,hh⟩ := h
  exact ⟨U,hU,fun ω z hz => hh ω z (hz.trans (add_le_add le_rfl hd))⟩

theorem AxisTube.restore (hu : 0 < u)
    (h : AxisTube P W f (fun z => σ z / u) n (δ * (u⁻¹ * K)) (C * (u⁻¹ * K))) :
    AxisTube P W f σ n (δ*K) ((C*u⁻¹)*K) := by
  obtain ⟨U,hU,hh⟩ := h
  rw [← mul_assoc] at hU
  refine ⟨U,hU,?_⟩
  intro ω z
  dsimp only
  intro hz
  apply hh ω z
  simp only [passageTime_div_response f σ hu,inv_mul_eq_div,← mul_div_assoc,← add_div,
    div_le_div_iff_of_pos_right hu]
  exact hz

theorem AxisTube.pullback (hW : Measurable W) (h : AxisTube (P.map W) id f σ n δ C) :
    AxisTube P W f σ n δ C := by
  obtain ⟨U,hU,hh⟩ := h
  exact ⟨_,isOs_comp_measurePreserving (show MeasurePreserving W P (P.map W) from
    ⟨hW,rfl⟩) hU,fun ω z => hh (W ω) z⟩

theorem canonical_axis_tubes (hμ : IsWhiteNoise id μ)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) (hδ : 0 < δ) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n in atTop,
      let A := axisFluctuation μ id f σ n
      0 < A ∧ AxisTube μ id f σ n (δ*A) (C*A) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨ε,c,c₀,_,hε,hc,hc₀,_,hw⟩ := common_axis_growth
  obtain ⟨T,hT,⟨u,hu,hX,hcmp⟩,hp⟩ :=
    hw hμ hf₀ hrad hf hI hσ ⟨a,b,ha,hb⟩ hder hsign
  have he := axis_powers_div_response (μ := μ) (f := f) (σ := σ)
    (T := T) (c := c) (α := 50/1099+ε) (β := 1/3-ε) hu hp
  let d := min c₀ (δ*c)⁻¹
  have hd : 0 < d := by unfold d; positivity
  let K := (c*d)⁻¹
  have hK : 0 < K := by unfold K; positivity
  have hδK : δ ≤ K := by
    rw [show K = 1/(c*d) by rw [one_div],le_div_iff₀ (by positivity),← mul_assoc]
    exact (mul_le_mul_of_nonneg_left (min_le_right c₀ _) (mul_pos hδ hc).le).trans_eq
      (mul_inv_cancel₀ (mul_pos hδ hc).ne')
  have hQ (n) (hn : T ≤ n) : d * axisRadius μ f (fun z => σ z / u) n ≤
      axisFluctuation μ id f (fun z => σ z / u) n := by
    have hr := axisRadius_one (μ := μ) hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) (zero_le_one.trans (hT.trans hn))
    exact (mul_le_mul_of_nonneg_right (min_le_left _ _) (zero_le_one.trans hr)).trans (hcmp n hn).1
  obtain ⟨C,hC,hh⟩ := variance_axis_tubes hμ hrad hf (hσ.continuous.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hX hT hc hd
    (by norm_num : (0:ℝ) < 1/100) le_rfl (by linarith only [hε]) (by linarith only [hε])
    hK (by rw [mul_assoc,inv_mul_cancel₀ (mul_pos hc hd).ne']) he hQ
  refine ⟨C*u⁻¹,by positivity,?_⟩
  filter_upwards [hh,eventually_ge_atTop T] with n hn ht
  dsimp only at hn ⊢
  rw [axisFluctuation_div_response μ f σ hu] at hn
  have hA := (hp n ht n le_rfl).1
  exact ⟨hA,(hn.restore hu).restrict (mul_le_mul_of_nonneg_right hδK hA.le)⟩

end FPP3
