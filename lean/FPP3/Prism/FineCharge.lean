module

public import FPP3.Prism.FineContact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the charge at the coarser observation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {J : Finset (BoxGrid M)} {y : Pt 2}

theorem preserving_charge {Ω X : Type*} [MeasurableSpace Ω] [MeasurableSpace X]
    {P : Measure Ω} {Q : Measure X} {g : Ω → X} {Y T F : X → ℝ} {D : ℝ} {H : Ω → ℝ}
    (hg : MeasurePreserving g P Q) (hy : Integrable Y Q) (ht : Integrable T Q)
    (hf : Integrable F Q) (hh : Integrable H P)
    (hb : ∀ z, H z ≤ (Y (g z)+T (g z))/D + F (g z)) :
    (∫ z, H z ∂P) ≤ ((∫ x, Y x ∂Q)+(∫ x, T x ∂Q))/D + (∫ x, F x ∂Q) := by
  let G := fun x => (Y x + T x)/D + F x
  have hi : Integrable G Q := ((hy.add ht).div_const D).add hf
  have he : (∫ z, G (g z) ∂P) = ∫ x, G x ∂Q := by
    have hu : AEStronglyMeasurable G (P.map g) := hg.map_eq.symm ▸ hi.aestronglyMeasurable
    rw [← integral_map hg.measurable.aemeasurable hu,hg.map_eq]
  refine (integral_mono hh ((hg.integrable_comp hi.aestronglyMeasurable).mpr hi) hb).trans_eq (he.trans ?_)
  unfold G
  have hu : Integrable (fun x => (Y x + T x)/D) Q := (hy.add ht).div_const D
  rw [integral_add hu hf,integral_div,integral_add hy ht]

theorem fine_contact_integral (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-h ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ h)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hR : W ≤ R)
    (hj : ∀ i ∈ J, t-4*R ≤ Pt.lon (boxPoint l i) ∧ t-h < Pt.lon (boxPoint l i) ∧
      Pt.lon (boxPoint l i) ≤ t+10)
    (hs : 0 < s) (hsp : s ≤ exposureVariance k) (hs' : s < 1)
    (hsize : √(stripEnergy f a b c D (4*R)) * √(exposureVariance k) ≤ Q/4)
    (hsel : Measurable sel) (hG : MeasurableSet G)
    {v : (WhiteNoiseConfig (Pt 2) × ((BoxGrid M → ℝ) × (BoxGrid M → ℝ))) → BoxGrid M → ℝ}
    (hv : ∀ z, (∑ i, v z i^2) ≤ 1) (hv' : ∀ z i, i ∉ J → v z i = 0)
    {Z : (WhiteNoiseConfig (Pt 2) × ((BoxGrid M → ℝ) × (BoxGrid M → ℝ))) → ℝ}
    (he : ∀ z, Z z = penalizedDisplacement (pathCurvature f a b D + 4*(stripEnergy f a b c D 1))
      (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) s R f σ Q δ W c u t (recordAt f σ n u Γ sel t z.1) (liftedState U (boxPoint l) (t+10) s z)) (v z)
      (liftedInnovation U (boxPoint l) (t+10) s z) -
      (∑ i, scaledPrefix f σ U Γ sel G t R z.1 i * v z i))
    (hi : Integrable Z (μ.prod (normalPairLaw (BoxGrid M)))) :
    (∫ z, Z z ∂(μ.prod (normalPairLaw (BoxGrid M)))) ≤
      ((∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂(μ.prod (normalVector (BoxGrid M)))) +
        (∫ obs, contactError (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ G A obs ∂(μ.prod (normalVector (BoxGrid M))))) / √(R*s) +
      (∫ obs, (selectedFraction U (boxPoint l) (exposureVariance k) f σ Q δ W c u (t-h) (recordAt f σ n u Γ sel (t-h)) obs)^2 ∂(μ.prod (normalVector (BoxGrid M)))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp := exposureVariance_bounds k
  have hh := coarseObservation_preserving hμ (cellFamily_orthogonal hU)
    (boxPoint l) (t+10) hp.1 hp.2 hs.le hsp hs'
  have hr := integrable_regretAt μ hf hσ.continuous ha hb U l hQ hδ hδ' W c u n Γ hsel k t h
  have hcte := contactError_integrable μ
    (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k))))
    Q δ hG hA
  have he' : ∀ d, MeasurableSet {ν | recordAt f σ n u Γ sel (t-h) ν = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  have hx := selectedFraction_sq_integrable hf hσ.continuous ha hb U (boxPoint l)
    (exposureVariance k) μ Q hδ hδ' W c u (t-h) he'
  refine preserving_charge hh hr hcte hx hi (fun z => ?_)
  rw [he z]
  exact fine_contact hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hR hj hs hsp hs' hsize (hv z) (hv' z) z

end FPP3
