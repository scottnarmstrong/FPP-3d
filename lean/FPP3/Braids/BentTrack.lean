module

public import FPP3.Braids.CutSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Square-root modulus of a bounded trajectory with one change of velocity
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


theorem affineTrack_distance (h : (Icc a b).EqOn w₀ (affineTrack p q))
    (hl : l ∈ Icc a b) (hm : o ∈ Icc a b) (ho : l ≤ o) :
    dist (w₀ l) (w₀ o) = ‖q‖*((o:ℝ)-l) := by
  have he : 0 ≤ (o:ℝ)-l := sub_nonneg.mpr (by exact_mod_cast ho)
  rw [h hl,h hm,dist_comm,dist_eq_norm,affineTrack_increment,norm_smul,
    Real.norm_eq_abs,abs_of_nonneg he,mul_comm]

theorem bentTrack_distance (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (hl : l ∈ Icc a b) (hm : o ∈ Icc a b) (ho : l ≤ o) :
    dist (w₀ l) (w₀ o) ≤ (‖q₁‖+‖q₂‖)*((o:ℝ)-l) := by
  have he : 0 ≤ (o:ℝ)-l := sub_nonneg.mpr (by exact_mod_cast ho)
  rcases le_total o u with h|h
  · rw [affineTrack_distance h₁ ⟨hl.1,ho.trans h⟩ ⟨hm.1,h⟩ ho]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (norm_nonneg _)) he
  rcases le_total u l with h'|h'
  · rw [affineTrack_distance h₂ ⟨h',hl.2⟩ ⟨h,hm.2⟩ ho]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (norm_nonneg _)) he
  refine (dist_triangle _ (w₀ u) _).trans ?_
  rw [affineTrack_distance h₁ ⟨hl.1,h'⟩ (right_mem_Icc.mpr ha) h',
    affineTrack_distance h₂ (left_mem_Icc.mpr hb) ⟨h,hm.2⟩ h,add_mul]
  have hu : (u:ℝ) ≤ o := by exact_mod_cast h
  have hu' : (l:ℝ) ≤ u := by exact_mod_cast h'
  exact add_le_add (mul_le_mul_of_nonneg_left (sub_le_sub hu le_rfl) (norm_nonneg _))
    (mul_le_mul_of_nonneg_left (sub_le_sub le_rfl hu') (norm_nonneg _))

theorem bentTrack_regular (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂)) (h : ∀ i, ‖w₀ i‖ ≤ H) :
    RegularTrack a b w₀ := by
  refine ⟨H,(‖q₁‖+‖q₂‖)*√((b:ℝ)-a),?_,fun _ _ => mem_univ _,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right]
    exact h l
  intro l hl m hm h
  refine (bentTrack_distance ha hb h₁ h₂ hl hm h.le).trans ?_
  have he : 0 ≤ (m:ℝ)-l := sub_nonneg.mpr (by exact_mod_cast h.le)
  have he' : (m:ℝ)-l ≤ (b:ℝ)-a := sub_le_sub (by exact_mod_cast hm.2) (by exact_mod_cast hl.1)
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left ((Real.mul_self_sqrt he).symm.trans_le
    (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt he') (Real.sqrt_nonneg _))) (by positivity)

end FPP3
