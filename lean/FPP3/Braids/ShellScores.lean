module

public import FPP3.Braids.ShellMultiplicity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential moments for the failures measured at one shell
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


noncomputable def shellScore (A : ℕ → ℕ → Set E) (S : Finset ℕ) (j : ℕ) (y : E) : ℝ :=
  ∑ k ∈ S, (A j k).indicator (fun _ => (1:ℝ)) y

theorem shellScore_measurable (ha : ∀ j k, MeasurableSet (A j k)) (S : Finset ℕ) (j : ℕ) :
    Measurable (shellScore A S j) :=
  Finset.measurable_sum S (fun k _ => measurable_const.indicator (ha j k))

omit [MeasurableSpace E] in
theorem shellScore_card (A : ℕ → ℕ → Set E) (S : Finset ℕ) (j : ℕ) (y : E)
    [DecidablePred fun k => y ∈ A j k] :
    shellScore A S j y = ((S.filter fun k => y ∈ A j k).card:ℝ) := by
  classical
  rw [shellScore]
  have he (k : ℕ) : (A j k).indicator (fun _ => (1:ℝ)) y = if y ∈ A j k then 1 else 0 := by
    by_cases h : y ∈ A j k <;> simp [h]
  simp_rw [he]
  rw [← Finset.sum_filter]
  simp

omit [MeasurableSpace E] in
theorem shellScore_exp (hα : 0 ≤ α) (A : ℕ → ℕ → Set E) (S : Finset ℕ) (j : ℕ) (y : E) :
    exp (α * shellScore A S j y) ≤
      1 + ∑ k ∈ S, (A j k).indicator (fun _ => shellWeight α j k) y := by
  classical
  have he (k : ℕ) : (A j k).indicator (fun _ => shellWeight α j k) y =
      if y ∈ A j k then shellWeight α j k else 0 := by
    by_cases h : y ∈ A j k <;> simp [h]
  simp_rw [he]
  rw [← Finset.sum_filter,shellScore_card]
  exact shellWeight_sum hα j _

theorem shellScore_moment (hα : 0 ≤ α) (ha : ∀ j k, MeasurableSet (A j k))
    (hY : ∀ j, Measurable (Y j)) (S : Finset ℕ) (j : ℕ) :
    IntegralBound P (fun ω => exp (α * shellScore A S j (Y j ω)))
      (1 + ∑ k ∈ S, P.real (Y j ⁻¹' A j k) * shellWeight α j k) := by
  let G (k : ℕ) := (Y j ⁻¹' A j k).indicator (fun _ => shellWeight α j k)
  have hg (k : ℕ) (_ : k ∈ S) : Integrable (G k) P :=
    (integrable_const _).indicator ((hY j) (ha j k))
  have hi : IntegralBound P (fun ω => ∑ k ∈ S, G k ω)
      (∑ k ∈ S, P.real (Y j ⁻¹' A j k) * shellWeight α j k) := by
    refine ⟨integrable_finsetSum _ hg,le_of_eq ?_⟩
    rw [integral_finsetSum _ hg]
    exact Finset.sum_congr rfl fun k _ => by
      dsimp only [G]
      rw [integral_indicator_const _ ((hY j) (ha j k)),smul_eq_mul]
  have hu : IntegralBound P (fun _ => (1:ℝ)) 1 := ⟨integrable_const _,by simp⟩
  refine (hu.add hi).mono
    (measurable_const.mul ((shellScore_measurable ha S j).comp (hY j))).exp
    (fun _ => (exp_pos _).le) ?_
  refine ae_of_all _ (fun ω => ?_)
  exact shellScore_exp hα A S j (Y j ω)

end FPP3
