module

public import FPP3.Prism.PredictionWeight
public import FPP3.Prism.Denominator
public import FPP3.Prism.Decoded

/-!
# Prediction of a restricted arrival

The record is a parameter during the fresh integral. In particular
the terminal price and position are held fixed while missing
coordinates are integrated out.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {M N : ℕ}

noncomputable def recordWeight (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord M N) (ν : WhiteNoiseConfig (Pt 2)) : ℝ :=
  predictionWeight Q δ (coneResidual W c u t d (convolutionDensity f σ ν))

noncomputable def recordDenominator (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (l r : ι → ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord M N) :
    WhiteNoiseConfig (Pt 2) × (ι → ℝ) → ℝ :=
  freshAverage U l r (recordWeight f σ Q δ W c u t d)

noncomputable def conePrediction (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (l r : ι → ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord M N)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  -Q * log (recordDenominator U l r f σ Q δ W c u t d z)

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {l r : ι → ℝ}
  {μ : Measure (WhiteNoiseConfig (Pt 2))} {Q δ W c u t a b α ε η V : ℝ} {y : Pt 2}

omit [Fintype ι] in
theorem recordWeight_observed (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (Q δ W c u t : ℝ)
    (d : CrossingRecord M N) :
    Measurable[crossingInfo 1 t 12] (recordWeight f σ Q δ W c u t d) :=
  (continuous_predictionWeight Q δ).measurable.comp
    (coneResidual_observed hs hc ha hb W c u t d)

theorem cone_denominator (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (h : ∀ i, l i ^ 2 + r i ^ 2 = 1)
    (ho : ObservedIn U l r (planePast 1 (1 * t + 12)))
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hQ : 2 ≤ Q) (hδ : 0 ≤ δ) (hδ' : δ ≤ 1)
    (he : ε + (2 * b + 1) * u ≤ 1) (ht : t ∈ Icc 0 (Pt.lon y))
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N)
    {G : Set (WhiteNoiseConfig (Pt 2))} {R : Finset (CrossingRecord M N)}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {s : WhiteNoiseConfig (Pt 2) → ℕ}
    (hsel : Measurable s) (hG : MeasurableSet G)
    (hcap : cappedPosition μ (fun ν => crossingCode M u t (Γ (s ν))) G t 12 α)
    (hα : 0 ≤ α) (hη : 0 ≤ η)
    (hg : ∀ ν ∈ G, let γ := Γ (s ν)
      let ρ := convolutionDensity f σ ν
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧ NearCurve ρ ε γ ∧ Aligned γ W c V ∧
        recordCode M N u t ρ γ ∈ R) :
    (μ.prod (normalVector ι)).real {z | recordDenominator U l r f σ Q δ W c u t
      (recordCode M N u t (convolutionDensity f σ z.1) (Γ (s z.1))) z < η} ≤
      μ.real Gᶜ + R.card * (η / (1 / 2) * α) := by
  refine fresh_denominator (d := fun ν => recordCode M N u t (convolutionDensity f σ ν) (Γ (s ν)))
    (F := recordWeight f σ Q δ W c u t) (R := R) hμ hU h ho
    (recordWeight_observed hs hσ ha hb Q δ W c u t)
    (fun _ _ => predictionWeight_bounds hδ hδ' _ _) (by norm_num) hη hα Prod.fst hG
    (crossingCode_measurable hsel Γ M u t) ?_ (hcap 1 (by norm_num))
  intro ν hν
  obtain ⟨h0,h1,hnear,hal,hR⟩ := hg ν hν
  have hm := (hσ.comp (Infra.Example.continuous_convolution f hs ν)).measurable
  have hh := (decoded_residual hal hc hW h0 h1 ht hu hu' hm ha (fun _ => hb _)
    hε hnear hM hN).2
  exact ⟨hR, predictionWeight_lower hδ hQ ((le_abs_self _).trans (hh.trans he))⟩

end FPP3
