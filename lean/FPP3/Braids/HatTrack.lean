module

public import FPP3.Braids.FourSlabAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two affine pieces with the prescribed peak displacement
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


noncomputable def peakTrack (a u b : ℚ) (e₀ v₀ : BraidSpace) : RationalTrajectory :=
  (Icc a b).indicator fun l => if l ≤ u
    then e₀ + ((l:ℝ)-u) • v₀ else e₀ + ((l:ℝ)-u) • (-v₀)

theorem peakTrack_left (hub : u ≤ b) (a : ℚ) (e₀ v₀ : BraidSpace) :
    (Icc a u).EqOn (peakTrack a u b e₀ v₀) (affineTrack (e₀-(u:ℝ) • v₀) v₀) := by
  intro l hl
  have hm : l ∈ Icc a b := ⟨hl.1,hl.2.trans hub⟩
  rw [peakTrack,indicator_of_mem hm,ite_eq_left hl.2,affineTrack,sub_smul]
  abel

theorem peakTrack_right (hau : a ≤ u) (b : ℚ) (e₀ v₀ : BraidSpace) :
    (Icc u b).EqOn (peakTrack a u b e₀ v₀) (affineTrack (e₀+(u:ℝ) • v₀) (-v₀)) := by
  intro l hl
  have hm : l ∈ Icc a b := ⟨hau.trans hl.1,hl.2⟩
  rw [peakTrack,indicator_of_mem hm,affineTrack]
  rcases hl.1.eq_or_lt with rfl|h
  · simp
  rw [ite_eq_right h.not_ge,sub_smul,smul_neg,smul_neg]
  abel

theorem peakTrack_at (hau : a ≤ u) (hub : u ≤ b) (e₀ v₀ : BraidSpace) :
    peakTrack a u b e₀ v₀ u = e₀ := by
  rw [peakTrack,indicator_of_mem (show u ∈ Icc a b from ⟨hau,hub⟩),ite_eq_left le_rfl,
    sub_self,zero_smul,add_zero]

noncomputable def hatTrack (N j : ℕ) (e₀ : BraidSpace) : RationalTrajectory :=
  peakTrack (hatTime N (j-1)) (hatTime N j) (hatTime N (j+1)) e₀ ((N:ℝ) • e₀)

theorem hatTrack_start (hN : 0 < N) (hj : j ≤ N) (e₀ : BraidSpace) :
    hatTrack N j e₀ 0 = if j = 0 then e₀ else 0 := by
  rcases Nat.eq_zero_or_pos j with h|h
  · subst j
    rw [ite_eq_left rfl,hatTrack,Nat.zero_sub,hatTime_zero]
    exact peakTrack_at le_rfl (hatTime_mem hN _).1 _ _
  rw [ite_eq_right h.ne',hatTrack,peakTrack]
  by_cases hm : (0:ℚ) ∈ Icc (hatTime N (j-1)) (hatTime N (j+1))
  · have hn : j = 1 := by
      have hh := hatTime_scaled hN (show j-1 ≤ N by omega)
      have hz := le_antisymm hm.1 (hatTime_mem hN _).1
      rw [hz,Rat.cast_zero,mul_zero] at hh
      have : 0 = j-1 := by exact_mod_cast hh
      omega
    rw [indicator_of_mem hm,ite_eq_left (hatTime_mem hN _).1,smul_smul,
      Rat.cast_zero,zero_sub,neg_mul,mul_comm (hatTime N j : ℝ),hatTime_scaled hN hj,hn]
    simp
  exact indicator_of_notMem hm _

end FPP3
