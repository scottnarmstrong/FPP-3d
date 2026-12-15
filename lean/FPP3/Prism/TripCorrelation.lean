module

public import FPP3.Prism.ProfileComparison
public import FPP3.Prism.RegretAt
public import FPP3.Prism.ReferenceRow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed regret and the physical boundary term
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M i j k m : ℕ} {a b s H I D Q δ W c u n B h r t τ α ρ : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
open IsotropicVariance.Infra.WhiteNoiseProps

noncomputable def tripCorrelation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) : ℝ → ℝ :=
  let t := planeStart n+i
  profileCorrelation μ (recordAt f σ n u Γ sel t) U (boxPoint s)
    (t+10) (t-h) (exposureVariance k) r f σ Q δ W c u t

noncomputable def tripRate (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) : ℝ → ℝ :=
  let t := planeStart n+i
  profileRate μ (recordAt f σ n u Γ sel t) U (boxPoint s)
    (t+10) (t-h) (exposureVariance k) r f σ Q δ W c u t

noncomputable def signedRegret (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) : ℝ :=
  ∫ z, regretAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) h z / √(exposureVariance k*r) ∂μ.prod (normalVector (BoxGrid M))

theorem tripCorrelation_regular (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hr : W ≤ 4*r) (hh : 0 ≤ h) (hh' : h ≤ 4*r)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ) (i k : ℕ) :
    Continuous (tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r) ∧
      ∀ z ∈ Ioo (0:ℝ) 1, HasDerivAt (tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r) (tripRate μ U s f σ Q δ W c u n Γ sel i k h r z) z := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let t := planeStart n+i
  exact profileCorrelation_regular μ (B := t-h) hf hσ ha hb (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hs) hD hc hW hQ hδ hδ' (exposureVariance_bounds k).1
    (by linarith only [hh]) hr (by linarith only [hh']) (le_refl (t+10))
    (recordAt f σ n u Γ sel t) u

theorem tripCorrelation_gap (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hr : W ≤ 4*r) (hh : 0 ≤ h) (hh' : h ≤ 4*r)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (i k : ℕ) :
    tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r 1 - tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r 0 +
      signedRegret μ U s f σ Q δ W c u n Γ sel i k h r ≤
      ∫ z, (priceAt U s f σ Q δ W c u n Γ sel k ((planeStart n+i)-h) (-10) z -
        priceAt U s f σ Q δ W c u n Γ sel k (planeStart n+i) (-10) z) / √(exposureVariance k*r) ∂μ.prod (normalVector (BoxGrid M)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let t := planeStart n+i
  have he := profileCorrelation_gap_le hμ (B := t-h) (Y := recordAt f σ n u Γ sel t)
    hf hσ ha hb (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hs) hD hc hW hQ hδ hδ' (exposureVariance_bounds k).1
    (by linarith only [hh]) hr (by linarith only [hh']) (le_refl (t+10)) (exposureVariance_bounds k).2 u
    (recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _)
  have he' : tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r 1 - tripCorrelation μ U s f σ Q δ W c u n Γ sel i k h r 0 ≤
      ((∫ z, priceAt U s f σ Q δ W c u n Γ sel k t h z ∂μ.prod (normalVector (BoxGrid M))) -
      ∫ z, priceAt U s f σ Q δ W c u n Γ sel k t (-10) z ∂μ.prod (normalVector (BoxGrid M))) / √(exposureVariance k*r) := by
    unfold priceAt
    rw [sub_neg_eq_add]
    exact he
  have hi := integrable_priceAt μ hf hσ.continuous ha hb U s hQ hδ hδ' W c u n Γ hsel k
  rw [signedRegret,integral_div,integral_div]
  unfold regretAt
  rw [integral_sub (hi _ _) (hi _ _),integral_sub (hi _ _) (hi _ _)]
  refine (add_le_add_left he' _).trans_eq ?_
  unfold t
  ring

end FPP3
