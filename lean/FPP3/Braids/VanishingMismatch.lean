module

public import FPP3.Braids.TubeIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A vanishing mismatch probability gives convergence in measure
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem vanishing_mismatch [IsProbabilityMeasure P] {Y Z : ℕ → Ω → ℝ}
    (hC : 0 < C) (hα : Tendsto α atTop atTop)
    (h : ∀ᶠ n in atTop, P {ω | Y n ω ≠ Z n ω} ≤
      ENNReal.ofReal (2*exp (-(α n ^ 2 / C)))) :
    TendstoInMeasure P (fun n ω => Y n ω - Z n ω) atTop (fun _ => 0) := by
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  have ha : Tendsto (fun n => α n ^ 2 / C) atTop atTop := by
    refine tendsto_atTop_mono' atTop ?_ hα
    filter_upwards [hα.eventually (eventually_ge_atTop C)] with n hn
    rw [le_div_iff₀ hC,pow_two]
    exact mul_le_mul_of_nonneg_left hn (hC.le.trans hn)
  have he := (tendsto_exp_neg_atTop_nhds_zero.comp ha).const_mul 2
  rw [mul_zero] at he
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds he
    (Eventually.of_forall fun _ => measureReal_nonneg) ?_
  filter_upwards [h] with n hn
  refine (ENNReal.toReal_mono ENNReal.ofReal_ne_top ((measure_mono ?_).trans hn)).trans_eq
    (ENNReal.toReal_ofReal (by positivity))
  intro ω hω h'
  simp [h',hε.not_ge] at hω

end FPP3
