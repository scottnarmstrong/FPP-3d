module

public import FPP3.PassageLaw
public import IsotropicVariance.Statements.Space.EOne
import IsotropicVariance.Paper.Proofs.Bridge.White
import IsotropicVariance.Paper.Proofs.Profiles.Basic
import IsotropicVariance.Infra.Example.LocalDensity

/-!
# Reduction to passage along a fixed axis

Transfer the stationarity and isotropy of the canonical model back to
arbitrary sample spaces. The reduction preserves the radius exactly,
including nonintegral radii.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Paper.Proofs
open scoped Distributions

namespace FPP3

variable {m : ℕ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt m)}
  {f : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ}

theorem identDistrib_passage_axis (hm : 1 ≤ m) (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1)
    (hc : Continuous σ) (hb : ∃ a b : ℝ, 0 < a ∧ ∀ z, a ≤ σ z ∧ σ z ≤ b) (u v : Pt m) :
    IdentDistrib (fun ω => passageTime (convolutionDensity f σ (W ω)) u v)
      (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (dist u v • e₁)) P P := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt m)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure (P.map W) :=
    (Measure.isProbabilityMeasure_map_iff hW.1.aemeasurable).2 inferInstance
  obtain ⟨a, b, ha, hab⟩ := hb
  have hρ := Infra.Example.isLocalDensity_convolutionDensity f hrad hs σ hc a b ha hab
  let S := Bridge.whiteSetting (P.map W) (Bridge.isWhiteNoise_id_map hW) _ hρ
  have hmap (x y : Pt m) :
      S.P.map (fun ω => S.passTime ω x y) =
        P.map (fun ω => passageTime (convolutionDensity f σ (W ω)) x y) :=
    (configuration_passage_aemeasurable (P.map W) hs hc x y).map_map_of_aemeasurable hW.1.aemeasurable
  refine ⟨passage_aemeasurable hW hs hc _ _, passage_aemeasurable hW hs hc _ _, ?_⟩
  rw [← hmap, ← hmap]
  exact Profiles.map_passTime_eq_map_TRV hm u v

/-- The nonnegative scale along the first coordinate vector. -/
noncomputable def axisFluctuation (P : Measure Ω) (W : Ω → WhiteNoiseConfig (Pt m))
    (f : 𝓓((⊤ : Opens (Pt m)), ℝ)) (σ : ℝ → ℝ) (n : ℝ) : ℝ :=
  Real.sqrt (variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e₁)) P)

omit [IsProbabilityMeasure P] in
theorem axisFluctuation_nonneg (n : ℝ) : 0 ≤ axisFluctuation P W f σ n :=
  Real.sqrt_nonneg _

theorem sqrt_variance_eq_axisFluctuation (hm : 1 ≤ m) (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1)
    (hc : Continuous σ) (hb : ∃ a b : ℝ, 0 < a ∧ ∀ z, a ≤ σ z ∧ σ z ≤ b)
    {n : ℝ} (hn : 0 ≤ n) {e : Pt m} (he : ‖e‖ = 1) :
    Real.sqrt (variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) =
      axisFluctuation P W f σ n := by
  have hd : dist 0 (n • e) = n := by
    rw [dist_zero_left, norm_smul, he, mul_one, Real.norm_eq_abs, abs_of_nonneg hn]
  rw [(identDistrib_passage_axis hm hW hrad hs hc hb 0 (n • e)).variance_eq, hd]
  rfl

end FPP3
