module

public import FPP3.Braids.NodeBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Using a local modulus of the cost to compare two paths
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

def CloseTracks (a b : ℚ) (H δ : ℝ) (w w' : RationalTrajectory) : Prop :=
  TracksIn a b H w ∧ TracksIn a b H w' ∧ ∀ t ∈ Icc a b, dist (w t) (w' t) ≤ δ

theorem CloseTracks.restrict (h : CloseTracks a b H δ w w') (ha : a ≤ c) (hb : d ≤ b) :
    CloseTracks c d H δ w w' :=
  ⟨fun _ ht => h.1 _ (Icc_subset_Icc ha hb ht),
    fun _ ht => h.2.1 _ (Icc_subset_Icc ha hb ht),
    fun _ ht => h.2.2 _ (Icc_subset_Icc ha hb ht)⟩

theorem middleTimes_step (a : ℚ) (m j : ℕ) :
    (middleTimes a m (j+1):ℝ)-middleTimes a m j = 1/(m:ℝ) := by
  simp only [middleTimes,Rat.cast_add,add_sub_add_right_eq_sub,uniformTimes_real_step]
  push_cast
  ring

noncomputable def middleCost (X : RationalField) (w : RationalTrajectory) (a : ℚ) (m j : ℕ) : ℝ :=
  rationalCost X (middleTimes a m j) (middleTimes a m (j+1))
    (middleNodes w a m j) (middleNodes w a m (j+1))

theorem middleCost_difference (h : CloseTracks a b H δ w w') (ht : 3 ≤ b-a)
    (hδ : 0 ≤ δ) (hm : 0 < m)
    (hx : RationalModulus X (1+a) (1+a+1) (1/(m:ℝ)) H δ ε) (hj : j < m) :
    |middleCost X w' a m j - middleCost X w a m j| ≤ ε := by
  have hl : 1+a ≤ middleTimes a m j := (middleTimes_zero a m).symm.trans_le
    ((middleTimes_strict a hm).monotone (Nat.zero_le _))
  have hr : middleTimes a m (j+1) ≤ 1+a+1 := ((middleTimes_strict a hm).monotone hj).trans_eq
    ((middleTimes_end a hm).trans (by ring))
  have hu := middleTimes_mem hm ht hj.le
  have hv := middleTimes_mem hm ht (show j+1 ≤ m from hj)
  have he := (middleTimes_step a m j).symm.le
  exact hx _ _ _ _ hl hr he hl hr he _ _ _ _
    (h.1 _ hu) (h.1 _ hv) (h.2.1 _ hu) (h.2.1 _ hv)
    (by simpa using hδ) (by simpa using hδ) (h.2.2 _ hu) (h.2.2 _ hv)

theorem exchange_middle_difference (h : CloseTracks a b H δ w w') (ht : 3 ≤ b-a)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hm : 0 < m)
    (hx : RationalModulus V.1 (1+a) (1+a+1) (1/(m:ℝ)) H δ ε)
    (hy : RationalModulus V.2 (1+a) (1+a+1) (1/(m:ℝ)) H δ ε)
    (S : Finset (Fin m)) (i : Fin m) :
    middleCost (exchangeFields S V i) w a m i.val +
      middleCost (exchangeFields S V.swap i) w' a m i.val ≤
        middleCost V.1 w a m i.val + middleCost V.2 w' a m i.val + 2*ε := by
  by_cases hi : i ∈ S
  · simp only [exchangeFields,ite_eq_left hi,Prod.snd_swap]
    linarith only [(abs_le.mp (middleCost_difference h ht hδ hm hx i.isLt)).2,
      (abs_le.mp (middleCost_difference h ht hδ hm hy i.isLt)).1]
  simp only [exchangeFields,ite_eq_right hi,Prod.fst_swap]
  linarith

end FPP3
