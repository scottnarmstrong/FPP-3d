module

public import FPP3.Prism.AgeRectangle
public import FPP3.Prism.ArrayBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The information rectangle for the selected near-optimal crossings
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b n u B : ℝ}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}

theorem trip_rectangle (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (hp : 0 < p) (hp' : p ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hJ : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card * (12 + 1600 * log B))
    (m : ℕ) {J : ℕ} (hj : J ≤ scaleCount n)
    (hK : 20 ≤ scaleCount n) {d : ℕ} (ht : 0 < d)
    {R : ℕ → ℕ → ℕ → Set ι}
    (hR : ∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1),
      R i j k ⊆ ageWindow C (planeStart n+i) n m j k) :
    (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1),
      recordBlockInformation μ (planePast 1 (1 * (planeStart n+i) + 12))
        (tripCode f σ n u Γ sel i) U C (planeStart n+i+10) (p*exposureVariance k) (p*exposureVariance (k+d)) (R i j k)) ≤
      (16 * ((m:ℝ)+1)) * (d * ((planeIndices n).card * (12 + 1600 * log B))) := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hJ (by positivity)) (by positivity))
  rw [Finset.mul_sum,Finset.mul_sum]
  refine Finset.sum_le_sum fun i hi => ?_
  exact restricted_age_rectangle hμ hU C (planeStart n+i+10) hp hp'
    (planePast 1 (1 * (planeStart n+i) + 12))
    (recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _) (planeStart n+i) m hj hK ht
    (hR i hi)

theorem lastRow_le_scaleCount {η : ℝ} (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hBn : B^11000 ≤ n) (hη : 1 ≤ η * B^1100) (hη' : η ≤ 1) :
    lastRow n B η ≤ scaleCount n := by
  have hb : 0 < B := by linarith
  have hh := log_le_log (by positivity) hBn
  rw [log_pow] at hh
  push_cast at hh
  have hi := lastRow_bound hn hL hB hη hη'
  have hu : (lastRow n B η : ℝ) ≤ scaleCount n := by
    linarith only [hh,hi,hL,(scaleCount_comparison hn hL).1]
  exact_mod_cast hu

theorem large_trip_rectangle (hμ : IsWhiteNoise id μ)
    (hf : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε u η p : ℝ} {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
      (C : ι → Pt 2) (Γ : ℕ → RectifiableCurve (Pt 2))
      (sel : WhiteNoiseConfig (Pt 2) → ℕ) (m d : ℕ) (R : ℕ → ℕ → ℕ → Set ι),
      OrthoTests U → 0 < p → p ≤ 1 → 0 < d → 0 < n → 2048 ≤ log n →
      B₀ ≤ B → 1 + log (2 + n) ≤ B → B^11000 ≤ n → 1 ≤ η * B^1100 → η ≤ 1 →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B^2 →
      0 ≤ ε → ε ≤ 1 / n → 1 / B^100 ≤ u → u ≤ 1 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (sel ν))) →
      (∀ i ∈ planeIndices n, ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (lastRow n B η+1),
        R i j k ⊆ ageWindow C (planeStart n+i) n m j k) →
      (∑ i ∈ planeIndices n, ∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (lastRow n B η+1),
      recordBlockInformation μ (planePast 1 (1 * (planeStart n+i) + 12))
        (tripCode f σ n u Γ sel i) U C (planeStart n+i+10) (p*exposureVariance k) (p*exposureVariance (k+d)) (R i j k)) ≤
        (16 * ((m:ℝ)+1)) * (d * ((planeIndices n).card * (12 + 1600 * log B))) := by
  obtain ⟨B₀,h₀,hh⟩ := trip_information_sum hμ hf hrad hs hI hσ ha hb hd
  refine ⟨B₀,h₀,?_⟩
  intro n B ε u η p U C Γ sel m d R hU hp hp' ht hn hL hB₀ hlog hBn hη hη' hv
    hε he hu hu' hsel hxy hnear hR
  have hB : log n ≤ B := (log_le_log hn (show n ≤ 2+n by linarith)).trans (by linarith)
  have hj := lastRow_le_scaleCount hn hL hB hBn hη hη'
  have hk : (20:ℝ) ≤ scaleCount n := by linarith only [hL,(scaleCount_comparison hn hL).1]
  have hi := hh Γ sel hB₀ hlog
    ((pow_le_pow_right₀ (show 1 ≤ B by linarith) (show 800 ≤ 11000 by norm_num)).trans hBn)
    hv hε he hu hu' hsel hxy hnear
  exact trip_rectangle hμ hU C hp hp' hs hσ.continuous ha hb hsel hi m hj
    (by exact_mod_cast hk) ht hR

end FPP3
