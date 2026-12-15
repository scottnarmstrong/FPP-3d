module

public import FPP3.Braids.RefreshEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The Efron–Stein bound for any finite partition into short steps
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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}
open IsotropicVariance.Infra.EfronStein
variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    {P : Measure Ω} {Q₀ : Measure Ξ} {U : Ω → ℝ}

theorem row_variance (h : ScaledModel ν ρ) (ht : UniformRowTail ρ A)
    (hτ : UnitSteps τ N) (hN : 0 < N) (hA : 0 ≤ A) :
    variance (rationalOrigin (rationalStep _ _ (hτ.1 hN))) (ν : Measure RationalField) ≤
      refreshCoefficient A * N * (log N+32)^2 := by
  have hm := rowPrice_measurable τ N
  have hl := rowPrice_memLp h hτ.1 hN
  rw [← (rowPrice_distribution h hτ.1 hN).variance_eq,variance_eq_sub hl]
  refine (efronStein_fin N (fun _ => RationalField) (slabLaw ν τ N) (rowPrice τ) hm hl).trans ?_
  have he := Finset.sum_le_sum (s := Finset.univ) (fun i _ => refresh_energy h ht hτ hA i)
  rw [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at he
  have hh := refreshCoefficient_pos hA
  have hp : 0 ≤ refreshCoefficient A * N * (log N+32)^2 := by positivity
  linarith only [he,hp]

theorem partition_variance (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ (i : RationalStep) (N : ℕ), stepSize i ≤ N →
        variance (rationalOrigin i) (ν : Measure RationalField) ≤ C*N*(log N+32)^2 := by
  obtain ⟨A,hA,h⟩ := uniform_row_tail hρ hr
  refine ⟨_,refreshCoefficient_pos hA,?_⟩
  intro ν hν i N hi
  have hn := (stepSize_pos i).trans_le hi
  have hN : 0 < N := by exact_mod_cast hn
  let τ := uniformTimes i.val.1 i.val.2 N
  have ht : UnitSteps τ N := by
    refine ⟨uniformTimes_strict i.property hN,?_⟩
    intro j _
    unfold τ
    rw [uniformTimes_real_step]
    exact (div_le_one hn).mpr hi
  have he : rationalStep _ _ (ht.1 hN) = i :=
    Subtype.ext (Prod.ext (uniformTimes_zero _ _ _) (uniformTimes_end _ _ hN))
  have hh := row_variance hν h ht hN hA
  rwa [he] at hh

end FPP3
