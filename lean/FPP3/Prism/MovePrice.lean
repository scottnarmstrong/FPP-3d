module

public import FPP3.Prism.RegretAt
public import FPP3.Prism.CosineBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Keeping the physical strip fixed while moving the crossing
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

noncomputable def priceChangeAt (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t h r : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) : ℝ :=
  (priceAt U s f σ Q δ W c u n Γ sel k t (h+r) z - priceAt U s f σ Q δ W c u n Γ sel k t h z) /
    √(exposureVariance k*r)

theorem integrable_priceChangeAt (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (k : ℕ) (t h r : ℝ) :
    Integrable (priceChangeAt U s f σ Q δ W c u n Γ sel k t h r) (μ.prod (normalVector (BoxGrid M))) :=
  ((integrable_priceAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k t (h+r)).sub
    (integrable_priceAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k t h)).div_const _

theorem priceChangeAt_move (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (k : ℕ) (t h r m : ℝ) (z : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    let S := √(exposureVariance k*r)
    priceChangeAt U s f σ Q δ W c u n Γ sel k t h r z - priceChangeAt U s f σ Q δ W c u n Γ sel k (t+m) (h+m) r z =
      regretAt U s f σ Q δ W c u n Γ sel k t h z / S - regretAt U s f σ Q δ W c u n Γ sel k (t+m) (h+m) z / S -
      regretAt U s f σ Q δ W c u n Γ sel k t (h+r) z / S + regretAt U s f σ Q δ W c u n Γ sel k (t+m) (h+m+r) z / S := by
  intro S
  unfold priceChangeAt regretAt S
  rw [show t + m - (h + m) = t - h by ring,
    show t + m - (h + m + r) = t - (h + r) by ring]
  ring

theorem tripActual_cosine_bounds (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (i k : ℕ) (h r T : ℝ) :
    0 ≤ tripActual μ (cosineTest T) U s f σ Q δ W c u n Γ sel i k h r ∧
      tripActual μ (cosineTest T) U s f σ Q δ W c u n Γ sel i k h r ≤ 4*T^2 :=
  integral_cosine_bounds (integrable_priceChangeAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k (planeStart n+i) h r) T

theorem tripActual_cosine_move (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel) (i k m : ℕ) (h r : ℝ) {T : ℝ} (hT : 0 < T) :
    abs (tripActual μ (cosineTest T) U s f σ Q δ W c u n Γ sel i k h r -
      tripActual μ (cosineTest T) U s f σ Q δ W c u n Γ sel (m+i) k (h+m) r) ≤
      2*T*(tripRegret μ U s f σ Q δ W c u n Γ sel i k h r + tripRegret μ U s f σ Q δ W c u n Γ sel i k (h+r) r) +
      2*T*(tripRegret μ U s f σ Q δ W c u n Γ sel (m+i) k (h+m) r +
        tripRegret μ U s f σ Q δ W c u n Γ sel (m+i) k (h+m+r) r) := by
  let t := planeStart n+i
  have hi := integrable_priceChangeAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k
  have hg (x y : ℝ) := (integrable_regretAt μ hf hσ ha hb U s hQ hδ hδ' W c u n Γ hsel k x y).div_const
    (√(exposureVariance k*r))
  rw [tripActual_priceAt,tripActual_priceAt]
  unfold tripRegret
  rw [show planeStart n + (↑(m+i) : ℝ) = t+m by unfold t; push_cast; ring]
  exact integral_cosine_move hT (hi t h r) (hi (t+m) (h+m) r) (hg t h) (hg (t+m) (h+m))
    (hg t (h+r)) (hg (t+m) (h+m+r)) (priceChangeAt_move U s f σ Q δ W c u n Γ sel k t h r m)

end FPP3
