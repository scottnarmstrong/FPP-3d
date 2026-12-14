module

public import FPP3.Prism.ChangeRow
public import FPP3.Prism.RowError
public import FPP3.Prism.TripInformation
public import FPP3.Prism.SavingPlanes
public import FPP3.Prism.SampledTaylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalized price changes on the crossing array

At plane index i and exposure level k, the reveal proceeds
from age h to age h+r. The fresh comparison always starts from
the coarse cut ten units past the current plane.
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

noncomputable def tripActual (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) : ℝ :=
  let t := planeStart n + i
  let p := exposureVariance k
  actualChangeMean μ ψ U (boxPoint s) p (t-h) (t-(h+r))
    (√(p*r)) f σ Q δ W c u t (tripCode f σ n u Γ sel i)

noncomputable def tripRedrawn (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (r : ℝ) : ℝ :=
  let t := planeStart n + i
  let p := exposureVariance k
  redrawnChangeMean (middleStrip (boxPoint s) t r) μ ψ U (boxPoint s) p (t-r) (t-(r+r))
    (√(p*r)) f σ Q δ W c u t (tripCode f σ n u Γ sel i)

noncomputable def tripFresh (μ : Measure (WhiteNoiseConfig (Pt 2))) (ψ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (s : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (i k : ℕ) (h r : ℝ) : ℝ :=
  let t := planeStart n + i
  let p := exposureVariance k
  freshChangeMean μ ψ U (boxPoint s) p (t+10) (t-h) (t-(h+r))
    (√(p*r)) f σ Q δ W c u t (tripCode f σ n u Γ sel i)

noncomputable def rowCharge (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D : ℝ) : ℝ :=
  20 * (13000 + (π/2)^2 * (4 * stripEnergy f a b c D 4))

theorem rowCharge_nonneg (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (D : ℝ)
    (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) : 0 ≤ rowCharge f a b c D := by
  have he := stripEnergy_nonneg f D ha hb hc (by norm_num : (0 : ℝ) ≤ 4)
  unfold rowCharge
  positivity

theorem middleStrip_between {C : BoxGrid M → Pt 2} {t r : ℝ} (hr : 0 < r)
    (i : BoxGrid M) (hi : i ∈ middleStrip C t r) :
    t - (r+r) < Pt.lon (C i) ∧ Pt.lon (C i) ≤ t - r := by
  obtain ⟨hl,hu⟩ := mem_ageStrip.mp hi
  exact ⟨by linarith, by linarith⟩

end FPP3
