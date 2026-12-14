module

public import FPP3.Prism.BudgetOverlap
public import FPP3.Prism.RecordAlphabet
public import FPP3.Prism.RecordPrice
public import FPP3.Prism.RecordError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The typical-record lemma for isotropic continuum FPP

The conclusions are simultaneous for both half-space observations.
The event is allowed to be exceptional on average over the integer
planes, with an explicit inverse sixtieth power loss.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem rotation_cutoff {a b B n : ℝ} (ha : 0 < a) (hb : 0 < b) (hB : 1 ≤ B)
    (hC : 1 / turnSlope a b ^ 2 ≤ B) (hn : B ^ 800 ≤ n) :
    B ^ 40 ≤ turnSlope a b ^ 2 * n := by
  have hp := turnSlope_pos ha hb
  rw [← div_le_iff₀' (by positivity), ← mul_one_div]
  refine (mul_le_mul_of_nonneg_left hC (pow_pos (zero_lt_one.trans_le hB) _).le).trans ?_
  rw [← pow_succ]
  exact (pow_le_pow_right₀ hB (by decide)).trans hn

noncomputable def tripCode (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (n u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (s : WhiteNoiseConfig (Pt 2) → ℕ)
    (i : ℕ) (ν : WhiteNoiseConfig (Pt 2)) : TripRecord n :=
  recordCode (recordExtent n) (recordExtent n) u (planeStart n + i)
    (convolutionDensity f σ ν) (Γ (s ν))

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem typical_records (hμ : IsWhiteNoise id μ)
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
      ∃ (E : ℕ → Set (WhiteNoiseConfig (Pt 2))) (R : ℕ → Finset (TripRecord n)),
        (∀ i ∈ planeIndices n, MeasurableSet (E i) ∧ ((R i).card : ℝ) ≤ n * B ^ 800 ∧
          (∀ ν ∈ E i, tripCode f σ n u Γ s i ν ∈ R i ∧
            Aligned (Γ (s ν)) (B ^ 4) (a / (4 * b)) (a / (8 * b))) ∧
          cappedPosition μ (fun ν => (tripCode f σ n u Γ s i ν).1) (E i)
            (planeStart n + i) 12 (B ^ 80 / n)) ∧
        (∑ i ∈ planeIndices n, μ.real (E i)ᶜ) ≤ (planeIndices n).card / B ^ 60 := by
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  let c := a / (4 * b)
  have hc : 0 < c := by unfold c; positivity
  obtain ⟨O, hover⟩ := budget_overlap hμ hp hrad hs hI hσ ha hb hd
  obtain ⟨C, ε₀, _, hε₀, h₁, hal⟩ := budget_alignment hμ hrad hs hσ.continuous ha hb
  let B₀ := max 100 (max (max O C) (max (max (1 / ε₀) (turnFactor a b c))
    (max (max b ((b + 1) / a)) (1 / turnSlope a b ^ 2))))
  refine ⟨B₀, le_max_left _ _, ?_⟩
  intro n B ε u Γ s hB₀ hlog hn hv hε he hm hu' hsel hxy hnear
  unfold B₀ at hB₀
  simp only [max_le_iff] at hB₀
  obtain ⟨hB, ⟨hO, hC⟩, ⟨hto, hK⟩, ⟨hbB, haB⟩, hturn⟩ := hB₀
  obtain ⟨hn₀, hj, _, _⟩ := plane_margin hB hn
  have hB₁ : 1 ≤ B := by linarith
  have hBp := zero_lt_one.trans_le hB₁
  have hn₁ : 1 ≤ n := by linarith
  have hnp := zero_lt_one.trans_le hn₁
  have hu : 0 < u := lt_of_lt_of_le (by positivity) hm
  have he' := he.trans (budget_tolerance hε₀ hB₁ hto hn).2
  obtain ⟨F, hF, hx, hdir⟩ := hal Γ s hn₁ hC hlog hε he' hxy hnear
  have hM := (record_extent_bound ha hb₀ hB₁ hbB haB hn hm (he'.trans h₁)).1
  have hsum := hover Γ s hO hB hlog hn hε he hu hu' hM hsel hxy hnear
  have hU := rotation_cutoff ha hb₀ hB₁ hturn hn
  have hU' : 1 ≤ B ^ 40 := one_le_pow₀ hB₁
  obtain ⟨E, R, hER, hprob⟩ := records_across_planes (α := B ^ 80 / n) (v := 12)
    hμ hrad hs hσ.continuous ha hb hc hnp hu (by norm_num) (by positivity)
    (show 0 < B ^ 400 by positivity) hU' hU (pow_le_pow_right₀ hB₁ (by decide)) hε
    ((he'.trans h₁).trans hU') hM (plane_mem hn₀) hsel hxy hnear hF hdir
    (by positivity) (scaled_variance hBp hv 400) (scaled_variance hBp hv 40) (recordExtent n)
  have hpos := record_position_count hB hK hn₁ hu hu' hm
  have hprice := record_price_count hB hK hb₀ hbB hu hu' hm hε (he'.trans h₁)
  refine ⟨E, R, ?_, hprob.trans (crossing_error_bound hB hn hj hx hpos hsum le_rfl
    (variance_nonneg _ _) hv)⟩
  intro i hi
  obtain ⟨hE, hEF, hR, hmem, hcap⟩ := hER i hi
  exact ⟨hE, (Nat.cast_le.mpr hR).trans (typical_record_card hB₁ hnp.le hpos hprice),
    (fun ν hν => ⟨hmem ν hν, hdir ν (hEF hν)⟩), hcap⟩

end FPP3
