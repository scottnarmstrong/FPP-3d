module

public import FPP3.Prism.SlopeMeasurable
public import FPP3.Prism.IntegralApproximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrable finite slope errors without dimension-free estimates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}
variable {L : ℝ} {M' : ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ} {V Z : Ω → ι → ℝ} {β : Finset ι}

theorem coordinate_difference_integrable [IsFiniteMeasure P]
    {F G : Ω → ℝ} (hf : Measurable F) (hg : Measurable G)
    (hF : ∀ w, |F w| ≤ L) (hG : ∀ w, |G w| ≤ M) :
    Integrable (fun w => (F w - G w)^2) P := by
  refine Integrable.of_bound ((hf.sub hg).pow_const 2).aestronglyMeasurable
    ((L+M)^2) (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) ((abs_sub _ _).trans (add_le_add (hF w) (hG w))) _

omit [Fintype ι] in
theorem block_difference_integrable [IsFiniteMeasure P]
    (hv : Measurable V) (hz : Measurable Z)
    (hV : ∀ w i, |V w i| ≤ L) (hZ : ∀ w i, |Z w i| ≤ M) (β : Finset ι) :
    Integrable (fun w => ∑ i ∈ β, (V w i - Z w i)^2) P := by
  refine integrable_finsetSum _ fun i _ =>
    coordinate_difference_integrable ((measurable_pi_apply i).comp hv)
      ((measurable_pi_apply i).comp hz) (fun w => hV w i) (fun w => hZ w i)

theorem bounded_slope_integrable [IsFiniteMeasure P]
    (hh : Measurable (Function.uncurry H)) (hv : Measurable V)
    (hH : ∀ z x, |H z x| ≤ M) (hV : ∀ w i, |V w i| ≤ L) (β : Finset ι) :
    Integrable (fun w => slopeError β (H w) (V w)) P :=
  block_difference_integrable (measurable_parametric_first hh) hv
    (fun z i => normalFirst_bounded_length hh.of_uncurry_left (hH z) i) hV β

end FPP3
