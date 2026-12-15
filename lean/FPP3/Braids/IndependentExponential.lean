module

public import FPP3.Braids.RecordSelection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Products of independent exponential bounds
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
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y₀ : Fin N → Ω → E}
variable {F : Fin N → Ω → ℝ} {M : ℝ}

omit [IsProbabilityMeasure P] in
theorem independent_exponential (hF : ∀ i, Measurable (F i)) (hi : iIndepFun F P)
    (hM : 0 ≤ M) (h : ∀ i, IntegralBound P (fun ω => exp (F i ω)) M) :
    IntegralBound P (fun ω => exp (∑ i, F i ω)) (M^N) := by
  let G (i : Fin N) (ω : Ω) := ENNReal.ofReal (exp (F i ω))
  have hg (i : Fin N) : Measurable (G i) := (hF i).exp.ennreal_ofReal
  have hh : iIndepFun G P :=
    hi.comp (fun _ x => ENNReal.ofReal (exp x)) (fun _ => measurable_id.exp.ennreal_ofReal)
  have he (ω : Ω) : ENNReal.ofReal (exp (∑ i, F i ω)) = ∏ i, G i ω := by
    rw [Real.exp_sum,ENNReal.ofReal_prod_of_nonneg (fun _ _ => (exp_pos _).le)]
  refine IntegralBound.from_lintegral (Finset.measurable_sum _ fun i _ => hF i).exp
    (fun _ => (exp_pos _).le) (by positivity) ?_
  simp_rw [he]
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun _ _ hh hg,ENNReal.ofReal_pow hM,
    show (ENNReal.ofReal M)^N = ∏ _i : Fin N, ENNReal.ofReal M by simp]
  refine Finset.prod_le_prod ?_
  intro i _
  unfold G
  rw [← ofReal_integral_eq_lintegral_ofReal (h i).1 (ae_of_all _ fun _ => (exp_pos _).le)]
  exact ENNReal.ofReal_le_ofReal (h i).2

theorem collective_exponential {G : Fin N → E → ℝ}
    (hY : ∀ i, Measurable (Y₀ i)) (hi : iIndepFun Y₀ P) (hG : ∀ i, Measurable (G i))
    (hM : 0 ≤ M) (h : ∀ i, IntegralBound P (fun ω => exp (G i (Y₀ i ω))) M) (s : ℝ) :
    P.real {ω | s ≤ ∑ i, G i (Y₀ i ω)} ≤ M^N*exp (-s) :=
  tail_of_exponential (independent_exponential
    (fun i => (hG i).comp (hY i)) (hi.comp G hG) hM h) s

theorem countable_failure {I : Type*} [Countable I]
    {A : I → Set Ω} {g : I → ℝ} (hg : ∀ i, 0 ≤ g i)
    (h : ∀ i, P.real (A i) ≤ g i) (hs : ∀ S : Finset I, ∑ i ∈ S, g i ≤ K) :
    P.real (⋃ i, A i) ≤ K := by
  have he := summable_of_sum_le hg hs
  have hK : 0 ≤ K := (tsum_nonneg hg).trans (he.tsum_le_of_sum_le hs)
  refine ENNReal.toReal_le_of_le_ofReal hK ((measure_iUnion_le A).trans ?_)
  refine (ENNReal.tsum_le_tsum (fun i => ?_)).trans
    ((ENNReal.ofReal_tsum_of_nonneg hg he).symm.trans_le
      (ENNReal.ofReal_le_ofReal (he.tsum_le_of_sum_le hs)))
  exact (ENNReal.ofReal_toReal (measure_ne_top P (A i))).symm.trans_le
    (ENNReal.ofReal_le_ofReal (h i))

end FPP3
