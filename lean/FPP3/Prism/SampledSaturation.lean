module

public import FPP3.Prism.SampledDensity
public import FPP3.Prism.Saturation
import Mathlib.Tactic.Linarith

/-!
# Saturation estimate for the actual Gaussian redraw

The passage-time variance belongs to the original medium. One
exceptional event controls all coordinates of the joint draw, and the
regularity event only refers to the original path.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b t W c α ε D p L Q u : ℝ} {N J : ℕ} {y : Pt 2}
  {Γ : WhiteNoiseConfig (Pt 2) → RectifiableCurve (Pt 2)} {G : Set (WhiteNoiseConfig (Pt 2))}

theorem saturation_from_discrepancy {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {X V : Ω → WhiteNoiseConfig (Pt 2)} {B : Set Ω} {δ : ℝ}
    (hμ : IsWhiteNoise id μ) (hw : MeasurePreserving X P μ) (hV : IsWhiteNoise V P)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hδ : 0 ≤ δ) (hQ : 0 < Q)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hG : MeasurableSet G)
    (hg : ∀ ν ∈ G, (Γ ν).toFun 0 = 0 ∧ (Γ ν).toFun 1 = y ∧
      NearCurve (convolutionDensity f σ ν) ε (Γ ν) ∧ Aligned (Γ ν) W c α)
    (herr : ε + (2 * b + 1) * u + δ * max W (12 / c) ≤ Q / 20)
    (h : ∀ z ∉ B, ∀ x, convolutionDensity f σ (V z) x ≤ convolutionDensity f σ (X z) x + δ)
    (h' : ∀ z x, t + 12 < Pt.lon x →
      convolutionDensity f σ (V z) x ≤ convolutionDensity f σ (X z) x) :
    P.real {z | coneResidual W c u t
      (recordCode N J u t (convolutionDensity f σ (X z)) (Γ (X z)))
      (convolutionDensity f σ (V z)) < -Q / 4} ≤
        μ.real Gᶜ + P.real B + 2 * (variance (fun ν =>
          passageTime (convolutionDensity f σ ν) 0 y) μ / (Q / 10) ^ 2) := by
  let A := {z | X z ∈ G ∧ z ∉ B}
  have hw' := whiteNoise_preserving hμ hw
  have hh : Aᶜ ⊆ X ⁻¹' Gᶜ ∪ B := by
    intro z hz
    by_cases hz' : z ∈ B
    · exact Or.inr hz'
    exact Or.inl (fun hv => hz ⟨hv,hz'⟩)
  have he := (measureReal_mono hh).trans ((measureReal_union_le _ _).trans
    (add_le_add (hw.measureReal_preimage hG.compl.nullMeasurableSet).le le_rfl))
  have hv := (passage_identDistrib hw' hμ hf hσ 0 y).variance_eq
  exact (fresh_saturation (Γ := Γ ∘ X) (A := A) (v := 12) hw' hV hf hσ ha hb hc hW
    hu hu' hε hδ hQ hN hJ ht (fun z hz => hg _ hz.1) (fun z hz x _ => h z hz.2 x)
    (fun z _ => h' z) herr).trans (add_le_add he (by rw [hv]; exact le_rfl))

theorem sampled_saturation (hμ : IsWhiteNoise id μ)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ) (hd : ∀ z, |deriv σ z| ≤ D)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hQ : 0 < Q)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hG : MeasurableSet G)
    (hg : ∀ ν ∈ G, (Γ ν).toFun 0 = 0 ∧ (Γ ν).toFun 1 = y ∧
      NearCurve (convolutionDensity f σ ν) ε (Γ ν) ∧ Aligned (Γ ν) W c α)
    (herr : ε + (2 * b + 1) * u + D * (3 * √p * L * (H * ∫ x, f x)) * max W (12 / c)
      ≤ Q / 20) :
    (drawLaw μ (BoxGrid M)).real {z | coneResidual W c u t
      (recordCode N J u t (convolutionDensity f σ z.1.1) (Γ z.1.1))
      (convolutionDensity f σ (sampledNoise U (boxPoint s) p (t + 10) z)) < -Q / 4} ≤
        μ.real Gᶜ + 6 * (Fintype.card (BoxGrid M) : ℝ) * exp (-(L ^ 2) / 2) +
          2 * (variance (fun ν => passageTime (convolutionDensity f σ ν) 0 y) μ /
            (Q / 10) ^ 2) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hU' := cellFamily_orthogonal hU
  obtain ⟨B,_,hB,hgood⟩ := good_draw_event hμ hU' hL
  have hw := originalNoise_preserving μ (BoxGrid M)
  have hV := whiteNoise_preserving hμ
    (sampledNoise_preserving hμ hU' (boxPoint s) hp hp' (t + 10))
  have hH := hU.2.1
  have hD := (abs_nonneg _).trans (hd 0)
  have hI : 0 ≤ ∫ x, f x := integral_nonneg hpos
  refine (saturation_from_discrepancy (B := B) (Γ := Γ)
    (δ := D * (3 * √p * L * (H * ∫ x, f x))) hμ hw hV hf hσ.continuous ha hb hc hW
    hu hu' hε (by positivity) hQ hN hJ ht hG hg herr ?_ ?_).trans
      (add_le_add (add_le_add le_rfl hB) le_rfl)
  · intro z hz x
    have hh := sampled_density_error hU hpos hσ hd hp hp' hL (t+10) (hgood z hz) x
    exact sub_le_iff_le_add'.mp (abs_le.mp hh).2
  intro z x hx
  exact (sampled_density_agree hU hs hf σ hp hp' z (by linarith)).le

end FPP3
