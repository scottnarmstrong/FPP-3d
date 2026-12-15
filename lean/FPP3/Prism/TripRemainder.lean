module

public import FPP3.Prism.SelectedRemainder
public import FPP3.Prism.PrefixVariation
public import FPP3.Prism.RecordSlopeBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The nonlinear heat estimate at a regular prefix
-/

@[expose] public section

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
variable {d : ℕ} {ξ ψ : ℝ}

noncomputable def prefixSlope (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (t β : ℝ) (m j k d : ℕ) : ℝ :=
  recordSlopeError μ (normalVector (BoxGrid M)) (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l)
    (t+10) (exposureVariance (k+d)) (driftStrip (boxPoint l) t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m) (scaledPrefix f σ U Γ sel G t (blockRadius n m j k))
    (unitFinePrice U (boxPoint l) (t+10) (t-(β*(rowRadius n j k : ℝ))) (exposureVariance k) (exposureVariance (k+d))
      (blockRadius n m j k) f σ Q δ W c u t)

noncomputable def tripRemainder (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (t ψ β : ℝ) (j k : ℕ) :
    (WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) → (BoxGrid M → ℝ) → ℝ :=
  selectedProfile U (boxPoint l) (t+10) (exposureVariance k) (recordAt f σ n u Γ sel t)
    (profileRemainder U (boxPoint l) (exposureVariance k) (ψ*(rowRadius n j k : ℝ))
      (β*(rowRadius n j k : ℝ)) (rowRadius n j k) f σ Q δ W c u t)

theorem prefixSlope_nonneg : 0 ≤ prefixSlope μ U l f σ Q δ W c u n Γ sel G t β m j k d :=
  recordSlopeError_nonneg

theorem tripRemainder_heat (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hm : m ≤ youngLevel n) (hd : 0 < d)
    (hs : SquareTilt (remainderBound (stripEnergy f a b c D 1)) ξ) :
    meanHeatMoment (μ.prod (normalVector (BoxGrid M)))
      (tripRemainder U l f σ Q δ W c u n Γ sel t ψ β j k) (driftStrip (boxPoint l) t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m) d ≤
      6 * exposureVariance m *
        (prefixSlope μ U l f σ Q δ W c u n Γ sel G t β m j k d +
         prefixSlope μ U l f σ Q δ W c u n Γ sel G t ψ m j k d +
         prefixSlope μ U l f σ Q δ W c u n Γ sel G t β m j k 0 +
         prefixVariation μ U l f σ u n Γ sel G t β m j k d) +
      2 * exposureVariance m * (prefixInformation μ U l f σ u n Γ sel t 1 (m+d) j k / ξ) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  obtain ⟨L,hL,hb'⟩ := uniform_coordinate_bound (G := fun i w => (scaledPrefix f σ U Γ sel G t (blockRadius n m j k)) w i)
    (scaledPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg (blockRadius n m j k))
  have hr : 0 ≤ (rowRadius n j k : ℝ) := by positivity
  exact selectedRemainder_heat (F := (scaledPrefix f σ U Γ sel G t (blockRadius n m j k))) (t := t) hμ hf hσ ha hb
    (cellFamily_orthogonal hU) (cellFamily_support_one hU hl) (fun z => (hD z).1)
    hc hW hQ hδ hδ' hsmall (le_mul_of_one_le_left hr hψ) (mul_le_mul_of_nonneg_right hβ hr)
    (mul_le_mul_of_nonneg_right hβ' hr) hm hs hy hL (fun w i => hb' i w) hd u

end FPP3
