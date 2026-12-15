module

public import FPP3.Braids.HatTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vanishing at the fixed endpoints of the support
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


theorem hatTrack_entrance (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (e₀ : BraidSpace) :
    hatTrack N j e₀ (hatTime N (j-1)) = 0 := by
  obtain ⟨hl,_,hr⟩ := hatTime_cut hN hj
  have he := hatTime_step (show j-1 < N by omega)
  rw [Nat.sub_add_cancel hj'] at he
  rw [hatTrack,peakTrack,indicator_of_mem (left_mem_Icc.mpr hr.le),ite_eq_left hl,smul_smul,
    ← neg_sub,he,neg_mul,one_div,inv_mul_cancel₀ (by positivity : (N:ℝ) ≠ 0)]
  simp

theorem hatTrack_exit (hj : j < N) (e₀ : BraidSpace) :
    hatTrack N j e₀ (hatTime N (j+1)) = 0 := by
  have hN := Nat.zero_lt_of_lt hj
  have hr := (hatTime_cut hN hj.le).2.2
  rw [hatTrack,peakTrack,indicator_of_mem (right_mem_Icc.mpr hr.le),
    ite_eq_right (hatTime_strict hj).not_ge,smul_neg,smul_smul,hatTime_step hj,one_div,
    inv_mul_cancel₀ (by positivity : (N:ℝ) ≠ 0)]
  simp

theorem hatTrack_before (hN : 0 < N) (hj : j ≤ N) (e₀ : BraidSpace)
    (ht : 0 < hatTime N (j-1)) : ∀ l ∈ Icc 0 (hatTime N (j-1)), hatTrack N j e₀ l = 0 := by
  intro l hl
  have hp : 0 < j := by
    by_contra! h
    have hz : j = 0 := by omega
    rw [hz,Nat.zero_sub,hatTime_zero] at ht
    exact (lt_irrefl _) ht
  rcases hl.2.eq_or_lt with rfl|h
  · exact hatTrack_entrance hN hj hp e₀
  unfold hatTrack peakTrack
  rw [indicator_of_notMem (fun hm => h.not_ge hm.1)]

theorem hatTrack_after (hN : 0 < N) (hj : j ≤ N) (e₀ : BraidSpace)
    (ht : hatTime N (j+1) < 1) : ∀ l ∈ Icc (hatTime N (j+1)) 1, hatTrack N j e₀ l = 0 := by
  intro l hl
  have hp : j < N := by
    rcases hj.eq_or_lt with h|h
    · subst j
      rw [hatTime_end hN (Nat.le_succ N)] at ht
      exact False.elim ((lt_irrefl _) ht)
    exact h
  rcases hl.1.eq_or_lt with rfl|h
  · exact hatTrack_exit hp e₀
  unfold hatTrack peakTrack
  rw [indicator_of_notMem (fun hm => h.not_ge hm.2)]

end FPP3
