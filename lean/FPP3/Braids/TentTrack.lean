module

public import FPP3.Braids.BentTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A triangular translation with velocities bounded even at a short end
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}


noncomputable def tentLeft (a u b : ℚ) (e₀ : BraidSpace) : BraidSpace :=
  (((b:ℝ)-u)/((b:ℝ)-a)) • e₀

noncomputable def tentRight (a u b : ℚ) (e₀ : BraidSpace) : BraidSpace :=
  (((a:ℝ)-u)/((b:ℝ)-a)) • e₀

noncomputable def tentTrack (a u b : ℚ) (e₀ : BraidSpace) : RationalTrajectory :=
  (Icc a b).indicator fun l =>
    if l ≤ u then ((l:ℝ)-a) • tentLeft a u b e₀ else ((l:ℝ)-b) • tentRight a u b e₀

theorem affineTrack_column (a l : ℚ) (q : BraidSpace) :
    affineTrack ((-(a:ℝ)) • q) q l = ((l:ℝ)-a) • q := by
  rw [affineTrack,← add_smul,neg_add_eq_sub]

theorem tentTrack_left (hb : u ≤ b) (a : ℚ) (e₀ : BraidSpace) :
    (Icc a u).EqOn (tentTrack a u b e₀)
      (affineTrack ((-(a:ℝ)) • tentLeft a u b e₀) (tentLeft a u b e₀)) := by
  intro l hl
  have he : l ∈ Icc a b := ⟨hl.1,hl.2.trans hb⟩
  rw [tentTrack,indicator_of_mem he,ite_eq_left hl.2,affineTrack_column]

theorem tentTrack_right (ha : a ≤ u) (b : ℚ) (e₀ : BraidSpace) :
    (Icc u b).EqOn (tentTrack a u b e₀)
      (affineTrack ((-(b:ℝ)) • tentRight a u b e₀) (tentRight a u b e₀)) := by
  intro l hl
  have he : l ∈ Icc a b := ⟨ha.trans hl.1,hl.2⟩
  rw [tentTrack,indicator_of_mem he,affineTrack_column]
  split
  · next h =>
      have hh := le_antisymm h hl.1
      subst l
      rw [tentLeft,tentRight,smul_smul,smul_smul]
      congr 1
      ring
  rfl

theorem tentTrack_ends (ha : a ≤ u) (hb : u ≤ b) (e₀ : BraidSpace) :
    tentTrack a u b e₀ a = 0 ∧ tentTrack a u b e₀ b = 0 := by
  rw [tentTrack_left hb a e₀ (left_mem_Icc.mpr ha),
    tentTrack_right ha b e₀ (right_mem_Icc.mpr hb),affineTrack_column,affineTrack_column]
  simp

theorem tentSpeeds (hab : a < b) (ha : a ≤ u) (hb : u ≤ b) (he : ‖e₀‖ = 1) :
    ‖tentLeft a u b e₀‖ + ‖tentRight a u b e₀‖ = 1 := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have hl : 0 ≤ (b:ℝ)-u := sub_nonneg.mpr (by exact_mod_cast hb)
  have hr : (a:ℝ)-u ≤ 0 := sub_nonpos.mpr (by exact_mod_cast ha)
  rw [tentLeft,tentRight,norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,
    abs_of_nonneg (div_nonneg hl ht.le),abs_of_nonpos (div_nonpos_of_nonpos_of_nonneg hr ht.le),
    he,mul_one,mul_one]
  field_simp
  ring

theorem tentTrack_bound (hab : a < b) (ha : a ≤ u) (hb : u ≤ b) (he : ‖e₀‖ = 1)
    (l : ℚ) : ‖tentTrack a u b e₀ l‖ ≤ (b:ℝ)-a := by
  by_cases h : l ∈ Icc a b
  · have hh := bentTrack_distance ha hb (tentTrack_left hb a e₀) (tentTrack_right ha b e₀)
      (left_mem_Icc.mpr hab.le) h h.1
    rw [(tentTrack_ends ha hb e₀).1,dist_zero_left,tentSpeeds hab ha hb he,one_mul] at hh
    exact hh.trans (sub_le_sub (by exact_mod_cast h.2) le_rfl)
  rw [tentTrack,indicator_of_notMem h,norm_zero]
  exact sub_nonneg.mpr (by exact_mod_cast hab.le)

end FPP3
