module

public import FPP3.Prism.SavingTransfer
public import FPP3.Prism.FirstLevelSaving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantitative first-row estimate at the chosen radii
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

theorem first_radius_square (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B)
    (hBn : B^11000 ≤ n)
    (k : ℕ) (hk : k ∈ exposureLevels n) : (firstRadius n k : ℝ)^2 ≤ n := by
  have hb := log_le_record_scale hn hlog
  have hl : 1 ≤ log n := by linarith
  have hh := (first_level_conditions hn hL hb hBn hk).2.2.2.2
  have hm := hh.trans ((div_le_one (pow_pos (zero_lt_one.trans_le hl) _)).mpr (one_le_pow₀ hl))
  refine radius_square_le (hl.trans hb) hBn hk (Nat.cast_nonneg _) ?_
  exact ((sqrt_le_sqrt hm).trans_eq sqrt_one).trans (one_le_pow₀ (hl.trans hb))

theorem budget_saving (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ L₀ : ℝ, 2048 ≤ L₀ ∧
      ∀ {s H I A n B : ℝ} {U : BoxGrid (recordExtent n) → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ},
      CellFamily s H I U → s ≤ 1 → 0 < A → 0 < n → L₀ ≤ log n →
      1+log (2+n) ≤ B → B^11000 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B^2 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      FirstLevelSaving μ f σ a b s A n B U Γ sel →
      savingProbability * (√A/4) ≤
        2 * √(arraySquare μ f σ a b s n B U Γ sel 0 1) + arrayRegret μ f σ a b s n B U Γ sel 0 2 +
        2 * (rowCharge f a b (a/(4*b)) D * rowTilt n B) + (1/log n ^ 100)*(√A/4) := by
  obtain ⟨B₀,_,hinfo⟩ := trip_information_sum hμ hpos hrad hf hI hσ ha hb hsign
  refine ⟨max 2048 B₀,le_max_left _ _,?_⟩
  intro s H I A n B U Γ sel hU hs hA hn hbig hlog hBn hv hsel hxy hnear hsave
  obtain ⟨hL,hB₀⟩ := max_le_iff.mp hbig
  obtain ⟨hn₀,hK,hB,hB',hb',_,hn₁,_,hu',hm,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have hJ := hinfo Γ sel (hB₀.trans hB) hlog hn₁ hv (one_div_pos.mpr hn).le
    le_rfl hm hu' hsel hxy hnear
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  have hr (k) (hk : k ∈ exposureLevels n) : B^5 ≤ 4*(firstRadius n k : ℝ) := by
    have hh := (pow_le_pow_right₀ hb' (by decide : 5 ≤ 1000)).trans
      (first_level_depth hn hL hB hBn hk).2.1
    linarith only [hh,Nat.cast_nonneg (α := ℝ) (firstRadius n k)]
  have hd (k) (hk : k ∈ exposureLevels n) :
      (↑(2*firstRadius n k) : ℝ)/(planeIndices n).card ≤ 1/log n ^ 100 := by
    push_cast
    rw [mul_comm]
    exact plane_loss hn₀ hL hB hBn (Nat.cast_nonneg _) (first_radius_square hn hL hlog hBn k hk)
      ((show 2 ≤ B by linarith).trans (le_self_pow₀ hb' (by decide)))
  simp only [arraySquare_one,arrayRegret,rowRadius_zero]
  exact saving_transfer (r := firstRadius n) hμ hf hσ ha hb hU hs hD hc (one_le_pow₀ hb')
    (pow_pos (zero_lt_one.trans_le hb') _) hδ hδ' hn₀ hK hB' hsel hJ hA hr hd hsave

end FPP3
