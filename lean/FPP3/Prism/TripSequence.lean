module

public import FPP3.Prism.TripInformation
public import FPP3.Prism.TripScale
public import FPP3.Prism.RecordTest
public import FPP3.Prism.Axis
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The information cost per dyadic scale tends to zero
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open IsotropicVariance.Paper
open scoped Distributions Topology

namespace FPP3

noncomputable def informationPerScale (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ) : ℝ :=
  (∑ i ∈ planeIndices n, tripInformation μ f σ n (tripMesh n) Γ s i) /
    (planeIndices n).card / scaleCount n

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ} {n : ℕ → ℝ}

theorem informationPerScale_nonneg (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (r : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) {s : WhiteNoiseConfig (Pt 2) → ℕ} (hm : Measurable s) :
    0 ≤ informationPerScale μ f σ r Γ s := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  refine div_nonneg (div_nonneg (Finset.sum_nonneg ?_) (Nat.cast_nonneg _)) (Nat.cast_nonneg _)
  intro i _
  exact recordInformation_nonneg (D := tripCode f σ r (tripMesh r) Γ s i)
    (crossingInfo_le 1 (planeStart r + i) 12)
    (recordCode_measurable hs hσ ha hb hm Γ _ _ _ _)

theorem subpower_information (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (h₀ : ∀ k, exp 2 ≤ n k) (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun k => log (recordBudget (axisFluctuation μ id f σ) (n k)) /
      (scaleCount (n k) : ℝ)) atTop (𝓝 0)) :
    ∃ (Γ : ℕ → ℕ → RectifiableCurve (Pt 2)) (s : ℕ → WhiteNoiseConfig (Pt 2) → ℕ),
      (∀ k, Measurable (s k)) ∧ (∀ k j, (Γ k j).toFun 0 = 0 ∧ (Γ k j).toFun 1 = n k • e₁) ∧
      (∀ k ν, NearCurve (convolutionDensity f σ ν) (1 / n k) (Γ k (s k ν))) ∧
      Tendsto (fun k => informationPerScale μ f σ (n k) (Γ k) (s k)) atTop (𝓝 0) := by
  have hn' (k) := (exp_pos _).trans_le (h₀ k)
  have he (k) : 0 < 1 / n k := one_div_pos.mpr (hn' k)
  choose Γ s hm hxy hnear using fun k =>
    configuration_near_path hs hσ.continuous ha hb 0 (n k • e₁) (he k)
  refine ⟨Γ, s, hm, hxy, hnear, ?_⟩
  obtain ⟨B₀, hB₀, h⟩ := trip_information_sum hμ hp hrad hs hI hσ ha hb hd
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (information_scale_limit hn hsmall)
    (Eventually.of_forall fun k =>
      informationPerScale_nonneg hμ hs hσ.continuous ha hb _ _ (hm k)) ?_
  filter_upwards [eventually_trip_scale axisFluctuation_nonneg hn hsmall B₀] with k hk
  let B := recordBudget (axisFluctuation μ id f σ) (n k)
  obtain ⟨hB, hl, hr, hA, hu, hu'⟩ := hk
  have hvar : variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n k • e₁)) μ ≤
      B ^ 2 := by
    have hh := pow_le_pow_left₀ (axisFluctuation_nonneg _) hA 2
    rw [axisFluctuation, sq_sqrt (variance_nonneg _ _)] at hh
    exact hh
  have hh := h (Γ k) (s k) hB hl hr hvar (he k).le le_rfl hu hu' (hm k) (hxy k) (hnear k)
  have hcard : 0 < ((planeIndices (n k)).card : ℝ) := by
    have hj := (plane_margin (hB₀.trans hB) hr).2.1
    exact pos_of_mul_pos_right ((hn' k).trans_le hj)
      ((show (0 : ℝ) ≤ 100 by norm_num).trans (hB₀.trans hB))
  exact div_le_div_of_nonneg_right ((div_le_iff₀' hcard).mpr hh) (Nat.cast_nonneg _)

end FPP3
