module

public import FPP3.Braids.FiniteColors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite codes for time and space in a bounded window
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
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

noncomputable def timeCode (k : ℕ) {o t : ℚ} (ht : t ∈ Icc o (o+1)) : Fin (k+1) :=
  ⟨⌊((t:ℝ)-o)*k⌋₊,by
    have hu : (t:ℝ)-o ≤ 1 := by exact_mod_cast (show t-o ≤ 1 by linarith only [ht.2])
    have he := mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg k)
    rw [one_mul] at he
    exact Nat.lt_succ_of_le ((Nat.floor_mono he).trans_eq (Nat.floor_natCast k))⟩

theorem timeCode_bounds (k : ℕ) (ht : a ∈ Icc o (o+1)) :
    ((timeCode k ht).val:ℝ) ≤ ((a:ℝ)-o)*k ∧
      ((a:ℝ)-o)*k ≤ ((timeCode k ht).val:ℝ) + 1 := by
  have he : 0 ≤ (a:ℝ)-o := sub_nonneg.mpr (by exact_mod_cast ht.1)
  exact ⟨Nat.floor_le (by positivity), (Nat.lt_floor_add_one _).le⟩

theorem timeCode_close (hk : 1 ≤ k)
    {ha : a ∈ Icc o (o+1)} {hb : b ∈ Icc o (o+1)}
    (he : timeCode k ha = timeCode k hb) : |(a:ℝ)-b| ≤ 2/(k:ℝ) := by
  have h₁ := timeCode_bounds k ha
  have h₂ := timeCode_bounds k hb
  rw [he] at h₁
  rw [le_div_iff₀ (by exact_mod_cast hk : (0:ℝ) < k),← abs_of_nonneg (Nat.cast_nonneg k : (0:ℝ) ≤ k),
    ← abs_mul,abs_le]
  constructor <;> linarith only [h₁.1,h₁.2,h₂.1,h₂.2]

noncomputable def spaceCode (hk : 1 ≤ k) (hx : ‖x‖ ≤ B) : WindowMesh ⌈B⌉₊ k :=
  Classical.choose (windowPoint_cover hk (hx.trans (Nat.le_ceil B)))

theorem spaceCode_close {hk : 1 ≤ k}
    {hx : ‖x‖ ≤ B} {hy : ‖y‖ ≤ B}
    (he : spaceCode hk hx = spaceCode hk hy) : dist x y ≤ 2/(k:ℝ) := by
  have h₁ : dist x (windowPoint _ _ (spaceCode hk hx)) ≤ meshRadius k :=
    Classical.choose_spec (windowPoint_cover hk (hx.trans (Nat.le_ceil B)))
  have h₂ : dist y (windowPoint _ _ (spaceCode hk hy)) ≤ meshRadius k :=
    Classical.choose_spec (windowPoint_cover hk (hy.trans (Nat.le_ceil B)))
  rw [he] at h₁
  rw [dist_comm] at h₂
  have h₃ : (1:ℝ) ≤ k := by exact_mod_cast hk
  have h₄ : meshRadius k ≤ 1/(k:ℝ) := by
    rw [meshRadius,pow_two,one_div]
    exact mul_le_of_le_one_left (by positivity) (inv_le_one_of_one_le₀ h₃)
  exact (dist_triangle _ _ _).trans ((add_le_add h₁ h₂).trans ((add_le_add h₄ h₄).trans_eq (by ring)))

end FPP3
