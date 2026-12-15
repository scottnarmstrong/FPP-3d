module

public import FPP3.Braids.RouteOffers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A section estimate for exchanges without measurable choices of paths
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}

theorem prod_failure_sections [IsProbabilityMeasure P] {A : Set (Ω × Ω)} {H : Ω → Prop}
    (hA : MeasurableSet A) (hδ : 0 ≤ δ)
    (h : ∀ x, H x → P.real {y | (x,y) ∈ A} ≤ δ) :
    (P.prod P).real A ≤ δ + P.real {x | ¬ H x} := by
  let B := {x | ¬ H x}
  let C := toMeasurable P B
  have he (x : Ω) : P (Prod.mk x ⁻¹' A) ≤
      ENNReal.ofReal δ + C.indicator (fun _ => 1) x := by
    by_cases hx : H x
    · refine le_trans ?_ le_self_add
      exact (ENNReal.ofReal_toReal (measure_ne_top P _)).symm.trans_le
        (ENNReal.ofReal_le_ofReal (h x hx))
    have hc : x ∈ C := subset_toMeasurable P B hx
    rw [Set.indicator_of_mem hc]
    exact (prob_le_one).trans le_add_self
  have hm : (P.prod P) A ≤ ENNReal.ofReal δ + P B := by
    rw [Measure.prod_apply hA]
    refine (lintegral_mono he).trans_eq ?_
    rw [lintegral_add_left measurable_const,lintegral_const,measure_univ,mul_one,
      lintegral_indicator (measurableSet_toMeasurable P B),setLIntegral_const,one_mul,
      measure_toMeasurable]
  refine (ENNReal.toReal_mono (ENNReal.add_ne_top.mpr
    ⟨ENNReal.ofReal_ne_top,measure_ne_top P B⟩) hm).trans_eq ?_
  rw [ENNReal.toReal_add ENNReal.ofReal_ne_top (measure_ne_top P B),ENNReal.toReal_ofReal hδ]
  rfl

theorem someExchange_bound (hν : RationalIndependent ν) (hτ : StrictMono τ)
    (hE : IsCompact E) (hL : IsClosed L) (hp : 0 ≤ p₁) (hr : 0 ≤ r)
    (N : ℕ) (D : ℝ) :
    (fieldPairLaw ν).real (someExchange τ N E L D)ᶜ ≤
      exp (-(p₁*N/8)) + (ν : Measure RationalField).real
        {X | ¬ routeOffer ν τ N E L D p₁ r X} :=
  prod_failure_sections (someExchange_measurable hE hL hτ N D).compl
    (exp_pos _).le fun _ h => routeOffer_section hν hτ hE.isClosed hp hr h

end FPP3
