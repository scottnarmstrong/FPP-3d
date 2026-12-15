module

public import FPP3.Braids.MarkCenter
public import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The time labels assigned to a single center
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {o₀ o₁ : MeshSite ν (1/5) n} {J₀ : Finset (MeshSite ν (1/5) n)}


noncomputable def centerTicks (n : ℕ) (s r : ℚ) : Finset ℤ :=
  Finset.Icc ⌊(s:ℝ)/dyadicSize n⌋
    (⌊(s:ℝ)/dyadicSize n⌋ + ⌈(r:ℝ)/dyadicSize n⌉)

theorem centerTicks_mem (o : MeshSite ν (1/5) n)
    (hs : s ≤ meshSiteTime o) (ht : meshSiteTime o < s+r) :
    (o.1.val:ℤ) ∈ centerTicks n s r := by
  have hp := dyadicSize_pos n
  have he : (meshSiteTime o:ℝ) / dyadicSize n = o.1.val := by
    rw [dyadicSize,div_inv_eq_mul,mul_comm]
    have hh := hatTime_scaled (by positivity : 0 < (2:ℕ)^n) o.1.isLt.le
    push_cast at hh
    exact hh
  have hl := div_le_div_of_nonneg_right (show (s:ℝ) ≤ meshSiteTime o by exact_mod_cast hs) hp.le
  have hu := div_lt_div_of_pos_right (show (meshSiteTime o:ℝ) < (s:ℝ)+r by exact_mod_cast ht) hp
  rw [he] at hl hu
  rw [add_div] at hu
  have hh : (o.1.val:ℝ) < (⌊(s:ℝ)/dyadicSize n⌋:ℝ) + ⌈(r:ℝ)/dyadicSize n⌉ + 1 := by
    linarith only [hu,Int.lt_floor_add_one ((s:ℝ)/dyadicSize n),Int.le_ceil ((r:ℝ)/dyadicSize n)]
  have he' : (o.1.val:ℤ) < ⌊(s:ℝ)/dyadicSize n⌋ + ⌈(r:ℝ)/dyadicSize n⌉ + 1 := by
    exact_mod_cast hh
  exact Finset.mem_Icc.mpr ⟨by exact_mod_cast ((Int.floor_le _).trans hl),by omega⟩

theorem centerTicks_card (h : dyadicSize n ≤ (r:ℝ)) (s : ℚ) :
    ((centerTicks n s r).card:ℝ) ≤ 3*((r:ℝ)/dyadicSize n) := by
  have hh := (one_le_div (dyadicSize_pos n)).mpr h
  have he : 1 ≤ ⌈(r:ℝ)/dyadicSize n⌉ :=
    by exact_mod_cast hh.trans (Int.le_ceil _)
  rw [centerTicks,Int.card_Icc,show (⌊(s:ℝ)/dyadicSize n⌋ + ⌈(r:ℝ)/dyadicSize n⌉ + 1 -
    ⌊(s:ℝ)/dyadicSize n⌋) = ⌈(r:ℝ)/dyadicSize n⌉+1 by omega,← Int.cast_natCast,Int.toNat_of_nonneg (by omega)]
  push_cast
  linarith only [hh,Int.ceil_lt_add_one ((r:ℝ)/dyadicSize n)]

end FPP3
