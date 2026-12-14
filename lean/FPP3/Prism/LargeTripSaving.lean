module

public import FPP3.Prism.SavingCharges
public import FPP3.Prism.SavingOccupation
public import FPP3.Prism.SavingSignal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First-level saving with explicit choices of every auxiliary scale

The hypotheses now only require a sufficiently large trip, a subpower
record budget through one fixed power bound, the variance estimate,
the selected path and the band for the first row.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b D : ℝ}

theorem large_trip_saving (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ s H I A L₀ : ℝ, 0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧
      0 < A ∧ 500 ≤ L₀ ∧
      (∀ M : ℕ, ∃ U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ), CellFamily s H I U) ∧
      ∀ {n B : ℝ} {U : BoxGrid (recordExtent n) → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      0 < n → L₀ ≤ log n → 1 + log (2 + n) ≤ B → B ^ 1100 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      CellFamily s H I U → ∀ {p r : ℝ}, 0 < p → B ^ 1000 ≤ r → 2*r ≤ n/2 →
      1 / log n ^ 11 ≤ p*r → p*r ≤ 1 / log n ^ 10 →
      (planeIndices n).card * savingProbability ≤
        ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid (recordExtent n))).real
          (tripSavingEvent U s p f σ (B ^ 1100) (1/n ^ 100) (B ^ 5) (a / (4*b)) (tripMesh n)
            n r Γ sel i (√(p * (A*r)) / 4)) := by
  obtain ⟨s,H,I,A,β,r₀,B₀,hs,hs',hH,hI',hA,hβ,_,_,hfam,hsave⟩ :=
    trip_saving hμ hpos hrad hf hI hσ ha hb hD hsign
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hD' := (abs_nonneg _).trans (hD 0).1
  let c := a / (4*b)
  have hc : 0 < c := by unfold c; positivity
  let L₀ := max 500 (max B₀ (max r₀ (max ((2 + (b+1)/a) / s)
    (max (4 + 3 * ((b+1)/a)) (max (10 / (β * log 2)) (max (12 / c)
    (max (4*b+3) (max (1/A) (max A (max (2 * redrawCoefficient D H (∫ x, f x) c)
    (max (cutCoefficient D H (∫ x, f x) c) (1 / savingProbability))))))))))))
  refine ⟨s,H,I,A,L₀,hs,hs',hH,hI',hA,le_max_left _ _,hfam,?_⟩
  intro n B U Γ sel hn hbig hlog hBn hv hsel hxy hnear hU p r hp hr hr' hlow hupp
  let L := log n
  unfold L₀ at hbig
  simp only [max_le_iff] at hbig
  obtain ⟨hL,hB₀,hr₀,hbox,hpref,hdec,hc',hmesh,hainv,haL,hcoeff,hcut,hprob⟩ := hbig
  have hL₁ : 1 ≤ L := by unfold L; linarith only [hL]
  have hL₁₀₀ : 100 ≤ L := by unfold L; linarith only [hL]
  have hl := zero_lt_one.trans_le hL₁
  have hB := log_le_record_scale hn hlog
  obtain ⟨hB₁,hBn',hn₈,hn₁⟩ := lower_scale_length hL₁ hB hBn
  have hn₅ := hL.trans (hB.trans hBn')
  have hBp := zero_lt_one.trans_le hB₁
  have hQ := hL.trans (hB.trans (le_self_pow₀ hB₁ (by decide : 1100 ≠ 0)))
  have hdraw := log_redraw_tail (by linarith only [hn₅]) hL
  have htail := floor_le_budget hB₁ hBn (show 200 ≠ 0 by decide)
  have hR := hdraw.trans htail
  have hG := (log_alignment_tail (by linarith only [hn₅]) hL hB).trans htail
  have hcov := trip_grid_margin ha hs hn₁ (hbox.trans (hB.trans hBn'))
  have hrl := (le_self_pow₀ hB₁ (show 1000 ≠ 0 by decide)).trans hr
  have hW := (pow_le_pow_right₀ hB₁ (by decide : 5 ≤ 1000)).trans hr
  have hrp := hBp.trans_le hrl
  have hrt := strip_occupation_tail ha hb'.le (by linarith only [hn₅]) (hpref.trans (hB.trans hBn'))
    hB₁ hB hβ (hdec.trans hB) hr
  have hpr := hupp.trans (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hL₁))
  rw [div_one] at hpr
  have hp' : p ≤ 1 := (le_mul_of_one_le_right hp.le (hB₁.trans hrl)).trans hpr
  have hroot := root_observation_small hB₁ hr hpr
  have hA' : 1/L ≤ A := by
    rw [div_le_iff₀ hl,mul_comm]
    exact (div_le_iff₀ hA).mp hainv
  have ht := signal_lower hl hA' hlow
  have ht' := signal_upper hL₁ hA.le haL hupp
  have hcost := redrawCost_small hD' hH.le hI.le hc hp.le hrp.le hL₁ hcoeff hA' hlow hupp
  have hprice := cut_price_small hD' hH.le hI.le hc hcut hc' hL₁₀₀ hB hBn hmesh hroot le_rfl
  have hcharge := log_trip_charge hn₅ hL hB hBn hprice
  have hbudget := log_saving_budget hL₁₀₀ hB hprob hR hG hcharge ht
  have he : 1/n + (2*b+1) * (1/L ^ 100) ≤ 1 := by
    have hh := mesh_cost_small hL₁₀₀ hB hBn hmesh
    have hu := hh.trans (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hL₁))
    rw [div_one] at hu
    exact (add_le_add le_rfl (mul_le_mul_of_nonneg_right
      (by linarith only [hb'] : 2*b+1 ≤ 4*b+2) (by positivity))).trans hu
  have hsat := saturation_cost_small hD' hH.le hI.le hc hcut hc' hL₁₀₀ hB hroot he
  refine hsave Γ sel (hB₀.trans hB) hlog hn₈ hv (by positivity) le_rfl
    (reciprocal_power_mono hL₁ hB le_rfl) ?_ hsel hxy hnear le_rfl le_rfl (by positivity)
    (floor_le_budget hB₁ hBn (show 100 ≠ 0 by decide)) he hU hcov hp hp' hl.le hR
    ((hr₀.trans hB).trans hrl) (by linarith only [hW,hrp]) hr' hrt hsat
    (by linarith only [ht',hQ]) hcost hbudget
  exact (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hL₁)).trans_eq (one_div_one)

end FPP3
