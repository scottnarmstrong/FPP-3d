module

public import FPP3.Prism.TripTransport
public import FPP3.Prism.FreshDouble
public import FPP3.Prism.FreshTerminal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First and second moments of the reference array
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

noncomputable def freshRow (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (h r : ℕ → ℝ) : ℝ :=
  rowAverage n fun i k => tripFresh μ ψ U s f σ Q δ W c u n Γ sel i k (h k) (r k)

theorem freshRow_sq_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (h r : ℕ → ℝ) :
    0 ≤ freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel h r :=
  rowAverage_nonneg fun _ _ _ _ => integral_nonneg fun _ => integral_nonneg fun _ => sq_nonneg _

theorem freshRow_abs_sq [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hsel : Measurable sel)
    (W c u : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (h : ℕ → ℝ)
    {r : ℕ → ℝ} (hr : ∀ k ∈ exposureLevels n, 0 < r k) :
    freshRow μ abs U s f σ Q δ W c u n Γ sel h r ^ 2 ≤ freshRow μ (fun x => x^2) U s f σ Q δ W c u n Γ sel h r := by
  refine (rowAverage_sq hn hK _).trans (rowAverage_mono ?_)
  intro i _ k hk
  let t := planeStart n + i
  have hp := exposureVariance_bounds k
  have hd : ∀ j, MeasurableSet {w | tripCode f σ n u Γ sel i w = j} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  exact freshChangeMean_abs_sq hf hσ ha hb (cellFamily_orthogonal hU) (boxPoint s)
    hp.1.le hp.2 (t+10) (t-h k) (t-(h k+r k)) (sqrt_pos_of_pos (mul_pos hp.1 (hr k hk)))
    hQ hδ hδ' W c u t hd

theorem tripFresh_double [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hD : ∀ t, |deriv σ t| ≤ D)
    (hc : 0 < c) (hW : 1 ≤ W) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsel : Measurable sel) (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (i k : ℕ)
    {r : ℝ} (hr : W ≤ 4*r) (hS : √(exposureVariance k*r) ≤ Q) :
    (tripFresh μ (fun x => x^2) U s f σ Q δ W c u n Γ sel i k (2*r) r +
      tripFresh μ (fun x => x^2) U s f σ Q δ W c u n Γ sel i k (3*r) r) / 2 -
      adjacentCost (stripEnergy f a b c D 4) * (√(exposureVariance k*r)/Q) ≤
      tripFresh μ (fun x => x^2) U s f σ Q δ W c u n Γ sel i k (2*r) (2*r) := by
  have hd : ∀ j, MeasurableSet {w | tripCode f σ n u Γ sel i w = j} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  let t := planeStart n + i
  have hp := exposureVariance_bounds k
  have hr' : 0 < r := by linarith only [hW,hr]
  unfold tripFresh
  rw [show 2*r+r = 3*r by ring, show 3*r+r = 4*r by ring, show 2*r+2*r = 4*r by ring]
  exact freshChangeMean_double (A := t+10) (B := t-2*r) (E := t-3*r) (G := t-4*r)
    hf hσ ha hb (cellFamily_orthogonal hU) (cellFamily_support_one hU hs) hD hc hW hQ hδ hδ'
    hp.1 hp.2 (by linarith) (by linarith) (by linarith) hr le_rfl hS u hd

end FPP3
