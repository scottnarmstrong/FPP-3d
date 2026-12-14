module

public import FPP3.Prism.RegretAt
public import FPP3.Prism.SavingChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging the saving to the later crossing
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}
variable {A : ℝ} {r : ℕ}

theorem trip_saving_change (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u n : ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (hsel : Measurable sel)
    (hA : 0 < A) (hr : 0 < r) (k i : ℕ) :
    (drawLaw μ (BoxGrid M)).real (tripSavingEvent U s (exposureVariance k) f σ Q δ W c u n r Γ sel i
      (√(exposureVariance k * (A * r)) / 4)) * (√A/4) ≤
      tripActual μ abs U s f σ Q δ W c u n Γ sel (2*r+i) k r r +
      tripRedrawn μ abs U s f σ Q δ W c u n Γ sel (2*r+i) k r +
      tripRegret μ U s f σ Q δ W c u n Γ sel (2*r+i) k (2*(r : ℝ)) r := by
  let d := planeStart n + i
  let e := d + 2*(r : ℝ)
  let p := exposureVariance k
  have hp := (exposureVariance_bounds k).1
  have hv := sqrt_pos_of_pos (mul_pos hp (Nat.cast_pos.mpr hr))
  have he : planeStart n + (↑(2*r+i) : ℝ) = e := by unfold e d; push_cast; ring
  have hgain : √(exposureVariance k * (A * r)) / 4 = (√A/4) * √(exposureVariance k*r) := by
    rw [mul_left_comm,sqrt_mul hA.le]
    ring
  have hd (t) : ∀ j, MeasurableSet {w | recordAt f σ n u Γ sel t w = j} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hh := saving_change_bound μ hf hσ ha hb U (boxPoint s) p hQ hδ hδ' W c u d e (e-r)
    (middleStrip (boxPoint s) e r) (hd d) (hd e) hv (√A/4)
  have hc : tripCode f σ n u Γ sel (2*r+i) = recordAt f σ n u Γ sel e := by
    ext w : 1
    rw [tripCode,he]
    rfl
  simp only [tripActual,tripRedrawn,tripRegret,hc,regretAt,priceAt,hgain,he]
  rw [show e - (r+r : ℝ) = d by unfold e; ring,show e - 2*(r : ℝ) = d by unfold e; ring,
    sub_neg_eq_add]
  exact hh

end FPP3
