module

public import FPP3.Braids.MovingComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic spatial and temporal Lipschitz estimate at fixed scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {η v t' u' : ℝ} {D : BraidCost}

theorem braidPoint_move (hL : 0 < L) (hW : 0 < W)
    (ht : |t-t'| ≤ η) (hx : dist x p ≤ η) :
    dist (braidPoint L W t x) (braidPoint L W t' p) ≤ (L+W)*η := by
  rcases le_total t t' with h|h
  · have hh := braidPoint_dist_upper hL.le hW.le h x p
    have hu := mul_le_mul_of_nonneg_right (abs_le.mp ht).1 hL.le
    linarith only [hh,hu,mul_le_mul_of_nonneg_left hx hW.le]
  · have hh := braidPoint_dist_upper hL.le hW.le h p x
    have hu := mul_le_mul_of_nonneg_right (abs_le.mp ht).2 hL.le
    rw [dist_comm,dist_comm p x] at hh
    linarith only [hh,hu,mul_le_mul_of_nonneg_left hx hW.le]

theorem passage_move {ρ : Pt 2 → ℝ} (hρ : Measurable ρ)
    (hb : 0 ≤ b) (hb' : ∀ z, ρ z ≤ b) {X Y P Q : Pt 2}
    (hx : dist X P ≤ H) (hy : dist Y Q ≤ H) :
    |passageTime ρ X Y - passageTime ρ P Q| ≤ 2*b*H := by
  have hh (A B C D : Pt 2) (hA : dist A C ≤ H) (hB : dist B D ≤ H) :
      passageTime ρ A B - passageTime ρ C D ≤ 2*b*H := by
    have h₁ := passageTime_triangle hρ hb' A C B
    have h₂ := passageTime_triangle hρ hb' C D B
    have h₃ := (passageTime_le_mul_dist hb' hb A C).trans (mul_le_mul_of_nonneg_left hA hb)
    rw [dist_comm] at hB
    have h₄ := (passageTime_le_mul_dist hb' hb D B).trans (mul_le_mul_of_nonneg_left hB hb)
    linarith only [h₁,h₂,h₃,h₄]
  have hr := hh P Q X Y (by rwa [dist_comm]) (by rwa [dist_comm])
  exact abs_le.mpr ⟨by linarith only [hr],hh X Y P Q hx hy⟩

end FPP3
