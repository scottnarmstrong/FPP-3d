module

public import FPP3.Braids.MiddleNodes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging the original node costs to a path budget
-/

@[expose] public section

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
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}

theorem nodePrice_budget (hm : 0 < m) (ht : 3 ≤ b-a)
    (h : FitsBudget X (fun t => (w t,p₀ t)) (Icc a b)) :
    nodePrice (middleTimes a m) (fun _ : Fin m => X) (middleNodes w a m) ≤
      p₀ (2+a) - p₀ (1+a) := by
  have he := prefix_sum (fun j => p₀ (middleTimes a m j)) m
  rw [middleTimes_end a hm,middleTimes_zero] at he
  refine le_trans ?_ he.le
  refine Finset.sum_le_sum fun i _ => ?_
  have hi := middleTimes_strict a hm (Nat.lt_succ_self i.val)
  rw [rationalCost_apply _ hi]
  exact h _ (middleTimes_mem hm ht i.isLt.le) _ (middleTimes_mem hm ht i.isLt) hi

theorem stepPrice_budget (hm : 0 < m) (ht : 3 ≤ b-a)
    (h : FitsBudget V.1 (fun t => (w t,p₀ t)) (Icc a b)) :
    stepPrice a b (∅ : Finset (Fin m)) V (w a) (w b) (middleNodes w a m) ≤ p₀ b - p₀ a := by
  have hs : a < 1+a := by linarith
  have hu : 2+a < b := by linarith
  have he : a ≤ b := by linarith
  have hh := h a (left_mem_Icc.mpr he) (1+a) ⟨hs.le,by linarith⟩ hs
  have hg := h (2+a) ⟨by linarith,hu.le⟩ b (right_mem_Icc.mpr he) hu
  have hc : exchangeFields (∅ : Finset (Fin m)) V = fun _ => V.1 := by
    funext j
    simp [exchangeFields]
  rw [stepPrice,hc,rationalCost_apply _ hs,rationalCost_apply _ hu]
  have hw : middleNodes w a m 0 = w (1+a) := by rw [middleNodes,middleTimes_zero]
  have hw' : middleNodes w a m m = w (2+a) := by rw [middleNodes,middleTimes_end a hm]
  rw [hw,hw']
  refine (add_le_add (add_le_add hh (nodePrice_budget hm ht h)) hg).trans_eq ?_
  ring

noncomputable def trailCost (τ : ℕ → ℚ) (N : ℕ) (S : Finset (Fin m))
    (V : RationalField × RationalField) (w : RationalTrajectory) : ℝ :=
  ∑ j : Fin N, stepPrice (τ j.val) (τ (j.val+1)) S V
    (w (τ j.val)) (w (τ (j.val+1))) (middleNodes w (τ j.val) m)

theorem trailCost_budget (hm : 0 < m) (hτ : LargeBlocks τ N)
    (ha : ActionLe V.1 w (Icc (τ 0) (τ N)) (τ 0) (τ N) C) :
    trailCost τ N (∅ : Finset (Fin m)) V w ≤ C := by
  obtain ⟨q,hq,hq'⟩ := (actionLe_interval_iff (hτ.1.monotone (Nat.zero_le _))).mp ha
  refine le_trans ?_ ((prefix_sum (fun j => q (τ j)) N).le.trans hq)
  refine Finset.sum_le_sum fun i _ => stepPrice_budget hm (hτ.2 i.val i.isLt).1 ?_
  exact fitsBudget_mono hq' (Icc_subset_Icc (hτ.1.monotone (Nat.zero_le _))
    (hτ.1.monotone i.isLt))

end FPP3
