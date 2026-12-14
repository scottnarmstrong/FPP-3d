module

public import FPP3.Prism.SavingAverage
import Mathlib.Tactic.Linarith

/-!
# First-level saving in the isotropic Gaussian metric

The grid constants and probability lower bound are fixed independently
of every scale. The statement exposes the numerical conditions needed
to apply it to a subpower sequence.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b D : ℝ}

theorem trip_saving (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ s H I A β r₀ B₀ : ℝ, 0 < s ∧ s ≤ 1 / 8 ∧ 0 < H ∧ 0 < I ∧
      0 < A ∧ 0 < β ∧ 1 ≤ r₀ ∧ 100 ≤ B₀ ∧
      (∀ M : ℕ, ∃ U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ), CellFamily s H I U) ∧
      ∀ {n B ε u Q W δ p L r : ℝ} {M : ℕ}
        {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} (Γ : ℕ → RectifiableCurve (Pt 2))
        (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      B₀ ≤ B → 1 + log (2 + n) ≤ B → B ^ 800 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      0 ≤ ε → ε ≤ 1 / n → 1 / B ^ 100 ≤ u → u ≤ 1 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (sel ν))) →
      B ^ 1100 ≤ Q → B ^ 5 ≤ W → 0 < δ → δ ≤ 1 / B ^ 1100 → ε + (2 * b + 1) * u ≤ 1 →
      CellFamily s H I U → 1 + (b * n + 1) / a + 1 ≤ s * M → 0 < p → p ≤ 1 → 0 ≤ L →
      redrawTail M L ≤ 1 / B ^ 1100 → r₀ ≤ r → W ≤ 2*r → 2*r ≤ n/2 →
      occupationTail a b β n r ≤ 1 / 2 →
      let c := a / (4*b)
      let κ := A * r
      let v := cutError b c W ε u (drawError D H (∫ x, f x) p L (3 * √p * L))
      ε + (2 * b + 1) * u + D * (3 * √p * L * (H * ∫ x, f x)) * max W (12 / c)
        ≤ Q / 20 →
      √(p * κ) / 2 ≤ Q / 4 →
      redrawCostError D H (∫ x, f x) p L (5 * coneSlope c * (2*r)) ≤ √(p * κ) / 2 →
      savingBudget (redrawTail M L) (2 * exp (-(B ^ 2)))
        (tripCharge M L B Q δ v) (√(p * κ)) B ≤ savingProbability →
      (planeIndices n).card * savingProbability ≤
        ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid M)).real
          (tripSavingEvent U s p f σ Q δ W c u n r Γ sel i (√(p * κ) / 4)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨s,H,I,A,β,r₀,hs,hs',hH,hI',hA,hβ,hr₀,hfam,henergy⟩ :=
    prefix_gradient_lower hμ hf hpos hI hσ ha hb hsign
  obtain ⟨B₁,hB₁,hfrac⟩ :=
    trip_fraction_sq hμ hpos hrad hf hI hσ ha hb (fun z => (hD z).1) hsign
  obtain ⟨B₂,_,hevents⟩ := trip_contact_events hμ hrad hf hσ.continuous ha hb
  refine ⟨s,H,I,A,β,r₀,max B₁ (max B₂ (max b ((b+1)/a))),hs,hs',hH,hI',hA,hβ,hr₀,
    hB₁.trans (le_max_left _ _),hfam,?_⟩
  intro n B ε u Q W δ p L r M U Γ sel hB hlog hn hv hε he hu hu' hsel hxy hnear
    hQ hW hδ hδ' herr hU hbox hp hp' hL hL' hr hgap hr' htail c κ v hsat hsize hcost hbudget
  obtain ⟨h₁,h₂,hbB,haB⟩ :=
    (show B₁ ≤ B ∧ B₂ ≤ B ∧ b ≤ B ∧ (b+1)/a ≤ B by simpa using hB)
  have hB₀ := hB₁.trans h₁
  have hB' : 1 ≤ B := by linarith
  have hBp := zero_lt_one.trans_le hB'
  have hn₀ := (plane_margin hB₀ hn).1
  have hnp : 0 < n := by linarith
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have he' : ε ≤ 1 := he.trans ((div_le_iff₀ hnp).mpr (by linarith))
  have hmn := record_extent_bound ha hb₀ hB' hbB haB hn hu he'
  have hy : ‖n • (e₁ : Pt 2)‖ = n := by
    rw [norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_pos hnp,mul_one]
  have hy' : Pt.lon (n • (e₁ : Pt 2)) = n := by rw [Pt.lon_smul,Pt.lon_e₁,mul_one]
  have hQ' := (pow_pos hBp _).trans_le hQ
  have hδ₁ := hδ'.trans (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hB'))
  rw [div_one] at hδ₁
  have hs₁ : s ≤ 1 := by linarith only [hs']
  have hrp := zero_lt_one.trans_le (hr₀.trans hr)
  have ht : 0 < √(p * κ) := by unfold κ; positivity
  obtain ⟨G,Bad,hG,hBad,hg,hbad,hal,hz,hcharge⟩ :=
    hevents h₂ hlog hn hε he hW hL (cellFamily_orthogonal hU)
  obtain ⟨E,hE,hE',hgrad⟩ := henergy (n • (e₁ : Pt 2)) hr
  rw [hy] at hE'
  have hF := hfrac Γ sel h₁ hlog hn hv hε he hu hu' hsel hxy hnear hQ hW hδ hδ'
    herr hU hs₁ hp.le hp' hL hL' hsat
  refine saving_average (α := a / (8*b)) hU hs₁ hf hpos hσ hD ha hb (by unfold c; positivity)
    ((one_le_pow₀ hB').trans hW) hp.le hp' hL hQ' hδ hδ₁ (lt_of_lt_of_le (by positivity) hu)
    hu' hε hn₀ hrp hgap hr' hmn.1 hmn.2 hBad hz hG hsel ?_ hE (hE'.trans htail) ?_
    ht hsize hcost ((savingBudget_mono hbad hg (hcharge hQ' hδ hδ₁ v) ht).trans hbudget) hF
  · intro ν hν
    exact ⟨(hxy _).1,(hxy _).2,hnear ν,hal ν hν _ (hxy _).1 (hxy _).2 (hnear ν)⟩
  intro ν hν e hl hu
  exact hgrad ν hν hε he' (hxy _).1 (hxy _).2 (hnear ν) hl (hu.trans_eq hy'.symm)
    hU (by rw [hy]; exact hbox)

end FPP3
