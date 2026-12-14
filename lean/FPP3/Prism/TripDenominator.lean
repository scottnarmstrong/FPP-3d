module

public import FPP3.Prism.ConePrediction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Quantitative denominator control over the middle planes

The list size times the position cap is polynomial in B. Choosing
the threshold B to the power −960 leaves the sixtieth-power loss
from the typical-record estimate.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {a b n B m u ε Q W δ : ℝ}

theorem denominator_error (hB : 100 ≤ B) (hn : 0 < n) (hm : m ≤ n * B ^ 800) :
    m * ((1 / B ^ 960) / (1 / 2) * (B ^ 80 / n)) ≤ 1 / B ^ 60 := by
  have hp : 0 < B := by linarith
  have hB' : 1 ≤ B := by linarith
  calc
    _ ≤ (n * B ^ 800) * ((1 / B ^ 960) / (1 / 2) * (B ^ 80 / n)) :=
      mul_le_mul_of_nonneg_right hm (by positivity)
    _ = 2 / B ^ 80 := by field_simp
    _ ≤ _ := by
      rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
      have hh := (show 2 ≤ B by linarith).trans (le_self_pow₀ hB' (show 20 ≠ 0 by decide))
      simpa only [← pow_add] using mul_le_mul_of_nonneg_right hh (pow_pos hp 60).le

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {l r : ℕ → ι → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}

theorem trip_denominator_uniform (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε u Q W δ : ℝ} (Γ : ℕ → RectifiableCurve (Pt 2))
      (s : WhiteNoiseConfig (Pt 2) → ℕ),
      B₀ ≤ B → 1 + log (2 + n) ≤ B → B ^ 800 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      0 ≤ ε → ε ≤ 1 / n → 1 / B ^ 100 ≤ u → u ≤ 1 →
      Measurable s → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
      2 ≤ Q → B ^ 4 ≤ W → 0 ≤ δ → δ ≤ 1 → ε + (2 * b + 1) * u ≤ 1 →
      ∀ {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        {l r : ℕ → ι → ℝ},
      OrthoTests U → (∀ i ∈ planeIndices n, (∀ j, l i j ^ 2 + r i j ^ 2 = 1) ∧
        ObservedIn U (l i) (r i) (planePast 1 (1 * (planeStart n + i) + 12))) →
      (∑ i ∈ planeIndices n, (μ.prod (normalVector ι)).real {z |
        recordDenominator U (l i) (r i) f σ Q δ W (a / (4 * b)) u (planeStart n + i)
          (tripCode f σ n u Γ s i z.1) z < 1 / B ^ 960}) ≤ (planeIndices n).card / B ^ 50 := by
  obtain ⟨C,hC,ht⟩ := typical_records hμ hp hrad hs hI hσ ha hb hd
  refine ⟨max C (max b ((b+1)/a)), hC.trans (le_max_left _ _), ?_⟩
  intro n B ε u Q W δ Γ s hB hlog hn hv hε he hu hu' hsel hxy hnear hQ hW hδ hδ' herr ι _ U l r hU ho
  obtain ⟨hCB,hbB,haB⟩ := (show C ≤ B ∧ b ≤ B ∧ (b+1)/a ≤ B from by simpa using hB)
  obtain ⟨G,R,hGR,herr'⟩ := ht Γ s hCB hlog hn hv hε he hu hu' hsel hxy hnear
  have hB₀ := hC.trans hCB
  have hB₁ : 1 ≤ B := by linarith
  have hBp := zero_lt_one.trans_le hB₁
  have hn₀ := (plane_margin hB₀ hn).1
  have hnp : 0 < n := by linarith
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have he' : ε ≤ 1 := he.trans ((div_le_iff₀ hnp).mpr (by linarith))
  have hmn := record_extent_bound ha hb₀ hB₁ hbB haB hn hu he'
  have hy : ‖n • (e₁ : Pt 2)‖ = n := by
    rw [norm_smul, norm_e₁, Real.norm_eq_abs, abs_of_pos hnp, mul_one]
  refine le_trans (b := ∑ i ∈ planeIndices n, (μ.real (G i)ᶜ + 1 / B ^ 60)) ?_ ?_
  · refine Finset.sum_le_sum fun i hi => ?_
    obtain ⟨hG,hR,hg,hcap⟩ := hGR i hi
    have hm := plane_mem hn₀ i hi
    have ht' : planeStart n + i ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by
      rw [Pt.lon_smul, Pt.lon_e₁, mul_one]
      constructor <;> linarith only [hm.2.1, hm.2.2, hn₀]
    refine le_trans (cone_denominator (Γ := Γ) (s := s) (R := R i) (V := a / (8 * b))
      hμ hU (ho i hi).1 (ho i hi).2 hs hσ.continuous ha hb (by positivity)
      ((one_le_pow₀ hB₁).trans hW) (lt_of_lt_of_le (by positivity) hu) hu' hε hQ hδ hδ'
      herr ht' (by rw [hy]; exact hmn.1) (by rw [hy]; exact hmn.2) hsel hG hcap
      (by positivity) (by positivity) ?_) (add_le_add le_rfl (denominator_error hB₀ hnp hR))
    intro ν hν
    exact ⟨(hxy _).1, (hxy _).2, hnear ν, aligned_mono (hg ν hν).2 hW, (hg ν hν).1⟩
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
  refine (add_le_add herr' le_rfl).trans ?_
  rw [← mul_one_div (↑(planeIndices n).card) (B ^ 60), ← mul_add,
    ← mul_one_div (↑(planeIndices n).card) (B ^ 50)]
  refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
  rw [← add_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  have hh := (show 1 + 1 ≤ B by linarith).trans (le_self_pow₀ hB₁ (show 10 ≠ 0 by decide))
  simpa only [← pow_add] using mul_le_mul_of_nonneg_right hh (pow_pos hBp 50).le

theorem trip_denominator (hμ : IsWhiteNoise id μ)
    (hp : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε u Q W δ : ℝ} (Γ : ℕ → RectifiableCurve (Pt 2))
      (s : WhiteNoiseConfig (Pt 2) → ℕ),
      B₀ ≤ B → 1 + log (2 + n) ≤ B → B ^ 800 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      0 ≤ ε → ε ≤ 1 / n → 1 / B ^ 100 ≤ u → u ≤ 1 →
      Measurable s → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν))) →
      2 ≤ Q → B ^ 4 ≤ W → 0 ≤ δ → δ ≤ 1 → ε + (2 * b + 1) * u ≤ 1 →
      OrthoTests U → (∀ i ∈ planeIndices n, (∀ j, l i j ^ 2 + r i j ^ 2 = 1) ∧
        ObservedIn U (l i) (r i) (planePast 1 (1 * (planeStart n + i) + 12))) →
      (∑ i ∈ planeIndices n, (μ.prod (normalVector ι)).real {z |
        recordDenominator U (l i) (r i) f σ Q δ W (a / (4 * b)) u (planeStart n + i)
          (tripCode f σ n u Γ s i z.1) z < 1 / B ^ 960}) ≤ (planeIndices n).card / B ^ 50 := by
  obtain ⟨C,hC,h⟩ := trip_denominator_uniform hμ hp hrad hs hI hσ ha hb hd
  refine ⟨C,hC,?_⟩
  intro n B ε u Q W δ Γ s hB hlog hn hv hε he hu hu' hsel hxy hnear hQ hW hδ hδ' herr
  exact h Γ s hB hlog hn hv hε he hu hu' hsel hxy hnear hQ hW hδ hδ' herr

end FPP3
