module

public import FPP3.Prism.Typical
public import FPP3.Prism.RecordBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Information in the observed white noise about the entire record

We observe the white noise through depth i plus twelve. Both the
rounded position and the rounded arrival price enter the information.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

noncomputable def tripInformation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (n u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ)
    (i : ℕ) : ℝ :=
  recordInformation μ (symbolMass μ (crossingInfo 1 (planeStart n + i) 12)
    (tripCode f σ n u Γ s i) univ)

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem trip_information_sum (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε u : ℝ} (Γ : ℕ → RectifiableCurve (Pt 2))
      (s : WhiteNoiseConfig (Pt 2) → ℕ),
      B₀ ≤ B → 1 + log (2 + n) ≤ B → B ^ 800 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      0 ≤ ε → ε ≤ 1 / n → 1 / B ^ 100 ≤ u → u ≤ 1 →
      Measurable s → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
      (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ s i) ≤
        (planeIndices n).card * (12 + 1600 * log B) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨B₀, h₀, h⟩ := typical_records hμ hp hrad hs hI hσ ha hb hd
  refine ⟨B₀, h₀, ?_⟩
  intro n B ε u Γ s hB₀ hlog hn hv hε he hm hu hsel hxy hnear
  obtain ⟨E, R, hER, hprob⟩ := h Γ s hB₀ hlog hn hv hε he hm hu hsel hxy hnear
  have hB := h₀.trans hB₀
  have hn₀ := (plane_margin hB hn).1
  have hn₁ : 1 ≤ n := by linarith
  have hnp := zero_lt_one.trans_le hn₁
  have hB₁ : 1 ≤ B := by linarith
  have hlog' : log n ≤ B := (log_le_log hnp (show n ≤ 2 + n by linarith)).trans (by linarith)
  let D := tripCode f σ n u Γ s
  let past := fun i : ℕ => crossingInfo 1 (planeStart n + i) 12
  have hD (i) (d) : MeasurableSet {ν | D i ν = d} :=
    recordCode_measurable hs hσ.continuous ha hb hsel Γ _ _ _ _ d
  have hY (i) (g) : MeasurableSet {ν | (D i ν).1 = g} :=
    crossingCode_measurable hsel Γ _ _ _ g
  have hS (i) (hi : i ∈ planeIndices n) : ((R i).card : ℝ) ≤ n * B ^ (800 : ℝ) := by
    rw [rpow_ofNat]
    exact (hER i hi).2.1
  have hdim : (Fintype.card (TripRecord n) : ℝ) ≤ n ^ (9 : ℝ) := by
    rw [rpow_ofNat]
    exact tripRecord_card (by linarith)
  have he' := hprob.trans (div_le_div_of_nonneg_left (Nat.cast_nonneg _)
    (zero_lt_one.trans_le hB₁) (le_self_pow₀ hB₁ (by decide)))
  have hpos (i) (hi : i ∈ planeIndices n) :
      ∀ᵐ ν ∂μ, ν ∈ E i →
        eventMass μ (past i) (E i ∩ {w | (D i w).1 = (D i ν).1}) ν ≤ B ^ (800 : ℝ) / n := by
    have hcap := (hER i hi).2.2.2 1 (by simp)
    filter_upwards [eventually_all.mpr hcap] with ν hν
    intro _
    rw [rpow_ofNat]
    exact (hν (D i ν).1).trans
      (div_le_div_of_nonneg_right (pow_le_pow_right₀ hB₁ (by decide)) hnp.le)
  have hsum := crossing_information_sum (P := μ) (D := D) (E := E) (S := R) (past := past)
    (planeIndices n) Prod.fst (fun _ _ => crossingInfo_le _ _ _)
    (fun i _ => hD i) (fun i _ => hY i) (fun i hi => (hER i hi).1)
    hn₁ hB₁ hlog' (by norm_num : (0 : ℝ) ≤ 800) (by norm_num : (0 : ℝ) ≤ 9)
    hS hdim (fun i hi => Eventually.of_forall fun ν hν => ((hER i hi).2.2.1 ν hν).1) hpos he'
  exact hsum.trans_eq (by ring)

end FPP3
