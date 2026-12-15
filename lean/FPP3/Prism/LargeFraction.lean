module

public import FPP3.Prism.LargeContact
public import FPP3.Prism.TripFraction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform saturation charges at every observation scale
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

theorem large_fraction (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) (l H I : ℝ) :
    ∃ L₀ : ℝ, 2048 ≤ L₀ ∧ ∀ {n B : ℝ} {U : BoxGrid (recordExtent n) → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      0 < n → L₀ ≤ log n → 1 + log (2 + n) ≤ B → B ^ 11000 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      CellFamily l H I U → l ≤ 1 →
      ∀ k ∈ exposureLevels n,
        (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel k (planeStart n+i)) /
          ((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2) := by
  obtain ⟨B₀,_,hfrac⟩ := trip_fraction_sq hμ hpos hrad hf hI hσ ha hb (fun z => (hD z).1) hsign
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hD' := (abs_nonneg _).trans (hD 0).1
  let c := a / (4*b)
  have hc : 0 < c := by unfold c; positivity
  let L₀ := max 2048 (max B₀ (max (12 / c)
    (max (4*b+3) (cutCoefficient D H (∫ x, f x) c))))
  refine ⟨L₀,le_max_left _ _,?_⟩
  intro n B U Γ sel hn hbig hlog hBn hv hsel hxy hnear hU hl k hk
  unfold L₀ at hbig
  simp only [max_le_iff] at hbig
  obtain ⟨hL,hB₀,hc',hmesh,hcut⟩ := hbig
  obtain ⟨hn₀,_,hB,_,hb₁,hbn,hn₈,_,hu',hu,hδ,_⟩ := row_scale_bounds hn hL hlog hBn
  have hn₅ := (show 500 ≤ log n by linarith).trans (hB.trans hbn)
  have hQ := (pow_le_pow_right₀ hb₁ (by decide : 1100 ≤ 11000)).trans hBn
  have hε := one_div_pos.mpr hn
  have hp := exposure_small hn hL hB hBn hk
  have he : 1/n + (2*b+1) * (1/log n ^ 100) ≤ 1 := by
    have hh := mesh_cost_small (by linarith : 100 ≤ log n) hB hQ hmesh
    have hu := hh.trans (one_div_le_one_div_of_le zero_lt_one
      (one_le_pow₀ (by linarith : 1 ≤ log n)))
    rw [div_one] at hu
    exact le_trans (add_le_add_right (mul_le_mul_of_nonneg_right
      (show 2*b+1 ≤ 4*b+2 by linarith only [hb']) (by positivity)) _) hu
  have hs := saturation_cost_small hD' hU.2.1.le hI.le hc hcut hc' (by linarith) hB hp he
  have ht := (log_redraw_tail (by linarith only [hn₅]) (by linarith only [hL])).trans
    (floor_le_budget hb₁ hQ (show 200 ≠ 0 by decide))
  have hi := hfrac Γ sel (hB₀.trans hB) hlog hn₈ hv hε.le le_rfl hu hu' hsel hxy hnear
    (le_refl (B^1100)) (le_refl (B^5)) hδ (floor_le_budget hb₁ hQ (show 100 ≠ 0 by decide))
    he hU hl (exposureVariance_bounds k).1.le (exposureVariance_bounds k).2
    (by linarith : 0 ≤ log n) ht hs
  have hc' : 0 < ((planeIndices n).card:ℝ) := Nat.cast_pos.mpr (planeIndices_nonempty hn₀).card_pos
  refine le_trans (div_le_div_of_nonneg_right hi hc'.le) ?_
  rw [div_right_comm,div_self hc'.ne']
  exact small_scale_error hn hL hB

end FPP3
