module

public import FPP3.Growth.UpperComparison
public import FPP3.Growth.MeanComparison
public import FPP3.Growth.PastWindow
public import FPP3.Growth.LowerComparison
public import FPP3.Slow.ContinuumSlow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Common powers on both sides for all admissible metrics

Choose the window sizes, tail probability and powers first. Fix the noise law
and the two functions only after choosing the comparison constants in the conclusion.
The time constant cancels when comparing two distances.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem sharper_axis_growth :
    ∃ ε c c₀ c₁ : ℝ, 0 < ε ∧ 0 < c ∧ 0 < c₀ ∧ 0 < c₁ ∧
    ∀ {μ : Measure (WhiteNoiseConfig (Pt 2))} {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ},
    IsWhiteNoise id μ →
    (∀ x, 0 ≤ f x) → (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ M : ℝ, 1 ≤ M ∧
    (∃ u : ℝ, 0 < u ∧ NormalizedDirection μ f (fun z => σ z / u) ∧
      ∀ t : ℝ, M ≤ t →
        let Q := axisRadius μ f (fun z => σ z / u) t
        let F := axisFluctuation μ id f (fun z => σ z / u) t
        let m := ∫ ω, axialError f (fun z => σ z / u) t ω ∂μ
        c₀ * Q ≤ F ∧ F ≤ √2 * Q ∧ c₁ * Q ≤ m ∧ m ≤ 2 * Q) ∧
    ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
      let A := axisFluctuation μ id f σ m
      let B := axisFluctuation μ id f σ n
      0 < A ∧ c * (n/m)^((25:ℝ)/549+ε) ≤ B/A ∧ B/A ≤ c⁻¹ * (n/m)^((1:ℝ)/3-ε) := by
  -- All four constants are independent of the metric.
  let ρ := (1:ℝ)/100
  have hρ : 0 < ρ := by norm_num [ρ]
  obtain ⟨T,hT,hno⟩ := finite_future_obstruction hρ le_rfl
  obtain ⟨α,hα,hαT⟩ := slightly_larger_power hT ((25:ℝ)/549)
  let D := T^2
  have hD : 1 ≤ D := one_le_pow₀ hT
  obtain ⟨p,hp,htail⟩ := common_record_tail hρ le_rfl (fillingAllowance 0 D α+1+1)
  have hD₀ : 0 < D := zero_lt_one.trans_le hD
  let c := √(p/2) / D^α
  have hc : 0 < c := by unfold c; positivity
  have hc' : 2*(c*D^α)^2 ≤ p := by
    rw [show c*D^α = √(p/2) from div_mul_cancel₀ _ (by positivity),Real.sq_sqrt (by positivity)]
    exact le_of_eq (by ring)
  obtain ⟨β,L,hβ,hβ',hL,hbar⟩ := finite_past_obstruction hρ (by norm_num [ρ])
  obtain ⟨j,hj⟩ := exists_nat_gt L
  let k := (j:ℚ)
  have hk' : L ≤ (k:ℝ) := by simpa only [k,Rat.cast_natCast] using hj.le
  have hk : 0 < k := by exact_mod_cast (zero_lt_one.trans hL).trans_le hk'
  obtain ⟨Z,hZ,hgap⟩ :=
    common_origin_gap hρ (by norm_num [ρ]) (rationalStep 0 k hk)
  have hρα : ρ < α := lt_trans (by norm_num [ρ] : ρ < 25/549) hα
  obtain ⟨r,hr,hpow⟩ := ((eventually_ge_atTop (1:ℝ)).and
    ((tendsto_rpow_atTop (sub_pos.mpr hρα)).eventually (eventually_gt_atTop (√2/c)))).exists
  let ε := min (α - 25/549) (1/3 - β)
  have hε := lt_min (sub_pos.mpr hα) (sub_pos.mpr hβ')
  let K := √2 * max 1 (√2 * Z / c) * r / c
  have hr' := zero_lt_one.trans_le hr
  have hK : 0 < K := by unfold K; positivity
  obtain ⟨q,S,hq,hS,hs,hq',hscale⟩ := bias_scales hc K
  refine ⟨ε,min (c/√2) K⁻¹,c,c^2/(8*S),hε,lt_min (by positivity) (inv_pos.mpr hK),
    hc,by positivity,?_⟩
  intro μ f σ hμ hpos hrad hf hI hσ hb hder hsign
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  -- A first positive power ensures the existence of arbitrarily high records.
  have hlow₀ : ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n → ∀ e : Pt 2, ‖e‖ = 1 →
      let T := fun ω => passageTime (convolutionDensity f σ (id ω)) 0 (n • e)
      n^((1:ℝ)/22) ≤ Real.sqrt (variance T μ) := by
    by_contra hfail
    obtain ⟨r,ν,hr,hr',hν⟩ :=
      continuum_slow_law hμ hpos hrad hf hI hσ hb hder hsign hfail
    exact hν.impossible hr hr'
  obtain ⟨N,hN,habs⟩ := hlow₀
  obtain ⟨a,b,ha,hb⟩ := hb
  obtain ⟨u,hu,ht,hl,C,hC,_,hbase⟩ :=
    canonical_normalized_base hμ hrad hf hσ.continuous ha hb
  obtain ⟨d,hd⟩ := signed_response_order hsign
  have hlow : ∀ᶠ n : ℝ in atTop,
      u⁻¹*n^((1:ℝ)/22) ≤ axisFluctuation μ id f (fun z => σ z / u) n := by
    filter_upwards [eventually_ge_atTop N] with n hn
    rw [axisFluctuation_div_response μ f σ hu]
    refine mul_le_mul_of_nonneg_left ?_ (inv_pos.mpr hu).le
    have hh := habs n hn e₁ norm_e₁
    dsimp only at hh
    rwa [sqrt_variance_eq_axisFluctuation (by decide : 1 ≤ 2) hμ hrad hf hσ.continuous
      ⟨a,b,ha,hb⟩ ((zero_le_one.trans hN).trans hn) norm_e₁] at hh
  have hg := axisRadius_grows hf (hσ.continuous.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) (by norm_num : (1:ℝ)/100 < 1/22) (inv_pos.mpr hu) hlow
  -- Both comparisons apply to the same normalized model.
  obtain ⟨N',hN',hlo⟩ :=
    common_power_maximum hμ hrad hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) ⟨ht,hl⟩ hpos
      (fun x y h => div_le_div_of_nonneg_right (hd x y h) hu.le) hρ le_rfl hC hbase hg
      hT hno hα hαT (show D = T^2 from rfl) hp hc hc' htail
  obtain ⟨M,hM,hup⟩ :=
    upper_of_origin_gap hμ hrad hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) ⟨ht,hl⟩ hpos
      (fun x y h => div_le_div_of_nonneg_right (hd x y h) hu.le) hρ le_rfl hC hbase hα
      hβ hβ' hg hc hr hpow hL hbar hk hk' hZ hgap hN' hlo
  refine ⟨M,hN'.trans hM,⟨u,hu,⟨ht,hl⟩,?_⟩,?_⟩
  · exact normalized_mean_comparison hμ hrad hf (hσ.continuous.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) hpos (fun x y h => div_le_div_of_nonneg_right (hd x y h) hu.le)
      (hN'.trans hM) hc hK hβ'.le hq hS hs hq' hscale (fun n hn => hlo n (hM.trans hn)) hup
  intro m hm' n hmn
  have hNm := hM.trans hm'
  have hm₁ := hN'.trans hNm
  have hm₀ := zero_lt_one.trans_le hm₁
  have hn₀ := hm₀.trans_le hmn
  let Q := axisRadius μ f (fun z => σ z / u)
  have hQ : 1 ≤ Q m := axisRadius_one hf (hσ.continuous.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) hm₀.le
  have hfm := axisFluctuation_le_radius (μ := μ) hf (hσ.continuous.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) hm₀.le
  have hq := powerRatio_pos hQ hm₁ α
  have hA := lt_of_lt_of_le (mul_pos (mul_pos hc hq) (Real.rpow_pos_of_pos hm₀ α))
    (hlo m hNm m ⟨hm₁,le_rfl⟩)
  have hB := hlo n (hNm.trans hmn) m ⟨hm₁,hmn⟩
  have hU := hup m hm' n hmn
  rw [axisFluctuation_div_response μ f σ hu] at hA hB hfm
  rw [axisFluctuation_div_response μ f σ hu,axisFluctuation_div_response μ f σ hu] at hU
  have hmε : 25/549 + ε ≤ α := by linarith only [show ε ≤ α - 25/549 from min_le_left _ _]
  have hnε : β ≤ 1/3 - ε := by linarith only [show ε ≤ 1/3 - β from min_le_right _ _]
  refine two_powers_to_ratio (F := axisFluctuation μ id f σ) hu hm₁ hmn
    (by positivity : 0 < c/√2) hK hmε hnε hA ?_ hU rfl
  refine le_trans (mul_le_mul_of_nonneg_left hfm
    (by positivity : 0 ≤ c / √2 * (n/m)^α)) (le_trans (le_of_eq ?_) hB)
  change c / √2 * (n/m)^α * (√2 * Q m) = c * powerRatio Q α m * n^α
  rw [Real.div_rpow hn₀.le hm₀.le,powerRatio]
  have h₂ : 0 < √(2:ℝ) := by positivity
  field_simp

/-- The comparison at the exponent used in the original statements. -/
theorem common_axis_growth :
    ∃ ε c c₀ c₁ : ℝ, 0 < ε ∧ 0 < c ∧ 0 < c₀ ∧ 0 < c₁ ∧
    ∀ {μ : Measure (WhiteNoiseConfig (Pt 2))} {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ},
    IsWhiteNoise id μ →
    (∀ x, 0 ≤ f x) → (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ M : ℝ, 1 ≤ M ∧
    (∃ u : ℝ, 0 < u ∧ NormalizedDirection μ f (fun z => σ z / u) ∧
      ∀ t : ℝ, M ≤ t →
        let Q := axisRadius μ f (fun z => σ z / u) t
        let F := axisFluctuation μ id f (fun z => σ z / u) t
        let m := ∫ ω, axialError f (fun z => σ z / u) t ω ∂μ
        c₀ * Q ≤ F ∧ F ≤ √2 * Q ∧ c₁ * Q ≤ m ∧ m ≤ 2 * Q) ∧
    ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
      let A := axisFluctuation μ id f σ m
      let B := axisFluctuation μ id f σ n
      0 < A ∧ c * (n/m)^((50:ℝ)/1099+ε) ≤ B/A ∧ B/A ≤ c⁻¹ * (n/m)^((1:ℝ)/3-ε) := by
  obtain ⟨ε,c,c₀,c₁,hε,hc,hc₀,hc₁,h⟩ := sharper_axis_growth
  refine ⟨ε,c,c₀,c₁,hε,hc,hc₀,hc₁,?_⟩
  intro μ f σ hμ hpos hrad hf hI hσ hb hD hsign
  obtain ⟨M,hM,hu,hg⟩ := h hμ hpos hrad hf hI hσ hb hD hsign
  refine ⟨M,hM,hu,?_⟩
  intro m hm n hn
  obtain ⟨hpos',hlo,hup⟩ := hg m hm n hn
  have hm' : 0 < m := zero_lt_one.trans_le (hM.trans hm)
  have he : (50 : ℝ) / 1099 + ε ≤ 25 / 549 + ε := by
    linarith only
  exact ⟨hpos', le_trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le ((one_le_div hm').mpr hn) he) hc.le) hlo, hup⟩

/-- The sharper comparison on the original probability space, in arbitrary directions. -/
theorem sharper_growth : ∃ ε c : ℝ, 0 < ε ∧ 0 < c ∧
    ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}, IsWhiteNoise W P →
    ∀ f : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ x, 0 ≤ f x) →
    (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ∀ σ : ℝ → ℝ, ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ M : ℝ, 1 ≤ M ∧
      ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 → ∀ g : Pt 2, ‖g‖ = 1 →
        let A := Real.sqrt (variance (fun ω =>
          passageTime (convolutionDensity f σ (W ω)) 0 (m • e)) P)
        let B := Real.sqrt (variance (fun ω =>
          passageTime (convolutionDensity f σ (W ω)) 0 (n • g)) P)
        0 < A ∧ c * (n / m) ^ ((25 : ℝ) / 549 + ε) ≤ B / A ∧
          B / A ≤ c⁻¹ * (n / m) ^ ((1 : ℝ) / 3 - ε) := by
  obtain ⟨ε,c,_,_,hε,hc,_,_,h⟩ := sharper_axis_growth
  refine ⟨ε,c,hε,hc,?_⟩
  intro Ω _ P _ W hW f hpos hrad hf hI σ hσ hb hD hsign
  have hμ : IsWhiteNoise id (P.map W) :=
    IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨M,hM,_,hu⟩ := h hμ hpos hrad hf hI hσ hb hD hsign
  obtain ⟨a,b,ha,hb⟩ := hb
  refine ⟨M,hM,?_⟩
  intro m hm n hn e he g hg
  have hm' := (zero_le_one.trans hM).trans hm
  dsimp only
  rw [canonical_axisFluctuation hW hrad hf hσ.continuous ha hb hm' he,
    canonical_axisFluctuation hW hrad hf hσ.continuous ha hb (hm'.trans hn) hg]
  exact hu m hm n hn

end FPP3
