module

public import FPP3.Prism.ShiftScale
public import FPP3.Prism.SavingCharges
public import FPP3.Prism.ContactExpectation
public import FPP3.Prism.RowScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform contact events for the whole array
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {i d : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

theorem large_contact (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D) (l H I : ℝ) :
    ∃ L₀ : ℝ, 2048 ≤ L₀ ∧ ∀ {n B : ℝ} {U : BoxGrid (recordExtent n) → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      0 < n → L₀ ≤ log n → 1 + log (2 + n) ≤ B → B ^ 11000 ≤ n →
      (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      CellFamily l H I U →
      ∃ (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing (BoxGrid (recordExtent n)))),
        MeasurableSet G ∧ MeasurableSet A ∧
        (∀ ν ∈ G, let γ := Γ (sel ν)
          γ.toFun 0 = 0 ∧ γ.toFun 1 = n • e₁ ∧
          NearCurve (convolutionDensity f σ ν) (1/n) γ ∧ Aligned γ (B^5) (a/(4*b)) (a/(8*b))) ∧
        (∀ z ∉ A, GoodDraw U (log n) z) ∧
        ∀ k ∈ exposureLevels n, ∀ j : ℕ,
          meanContact μ f b (a/(4*b)) (B^5) (1/n) (tripMesh n) D H (log n) (B^1100) (1/n^100) G A k / rowSize n j ≤ (1/((scaleCount n):ℝ)^2) := by
  obtain ⟨B₀,_,hcontact⟩ := trip_contact_events hμ hrad hf hσ.continuous ha hb
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hD' := (abs_nonneg _).trans (hD 0).1
  let c := a / (4*b)
  have hc : 0 < c := by unfold c; positivity
  let L₀ := max 2048 (max B₀ (max (12 / c)
    (max (4*b+3) (cutCoefficient D H (∫ x, f x) c))))
  refine ⟨L₀,le_max_left _ _,?_⟩
  intro n B U Γ sel hn hbig hlog hBn hxy hnear hU
  unfold L₀ at hbig
  simp only [max_le_iff] at hbig
  obtain ⟨hL,hB₀,hc',hmesh,hcut⟩ := hbig
  obtain ⟨_,_,hB,_,hb₁,hbn,hn₈,_,_,_,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have hn₅ := (show 500 ≤ log n by linarith).trans (hB.trans hbn)
  have hQ := (pow_le_pow_right₀ hb₁ (by decide : 1100 ≤ 11000)).trans hBn
  have hQ' := pow_pos (zero_lt_one.trans_le hb₁) 1100
  have hε := one_div_pos.mpr hn
  obtain ⟨G,A,hG,hA,_,_,hg,hz,he⟩ :=
    hcontact (W := B^5) (L := log n) (hB₀.trans hB) hlog hn₈ hε.le le_rfl le_rfl
      (by linarith) (cellFamily_orthogonal hU)
  refine ⟨G,A,hG,hA,?_,hz,?_⟩
  · intro ν hν
    obtain ⟨h0,h1⟩ := hxy (sel ν)
    exact ⟨h0,h1,hnear ν,hg ν hν _ h0 h1 (hnear ν)⟩
  intro k hk j
  have hp := exposure_small hn hL hB hBn hk
  have hη : √(exposureVariance k) ≤ 3*√(exposureVariance k)*log n := by
    linarith only [mul_le_mul_of_nonneg_left hL (sqrt_nonneg (exposureVariance k)),
      sqrt_nonneg (exposureVariance k)]
  have hh := cut_price_small hD' hU.2.1.le hI.le hc hcut hc' (by linarith)
    hB hQ hmesh hp hη
  refine normalized_scale_error hn hL ?_ (rowSize_floor hn hL j)
  exact (he hQ' hδ hδ' _).trans (log_trip_charge hn₅ (by linarith) hB hQ hh)

end FPP3
