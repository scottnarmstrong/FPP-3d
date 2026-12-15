module

public import FPP3.Braids.MeshRecordGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time and price room for every selected radius
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}


theorem dyadic_gap_power (hα : α < β) (hC : 0 ≤ C) :
    ∀ᶠ n in atTop, C * (dyadicSize n)^β ≤ (dyadicSize n)^α := by
  filter_upwards [dyadicSize_small.eventually ((powerBound_const hC).mesh_small
    (sub_pos.mpr hα) zero_lt_one)] with n hn
  change C * (dyadicSize n)^(β-α) ≤ 1 at hn
  rw [Real.rpow_sub (dyadicSize_pos n),← mul_div_assoc,div_le_iff₀
    (Real.rpow_pos_of_pos (dyadicSize_pos n) α),one_mul] at hn
  exact hn

def MarkRoom (ν : ProbabilityMeasure RationalField) (ℓ d B D : ℝ)
    (S : Finset ℕ) (r₀ : ℕ → ℚ) : Prop :=
  ∀ j ∈ S, 13*(r₀ j:ℝ) ≤ D ∧ 2*d ≤ localWidth ν (r₀ j) ∧
    4*B ≤ localGauge ν (r₀ j) ∧ localSlope ν (r₀ j) ℓ ≤ (r₀ j:ℝ)^((21:ℝ)/100)

theorem mark_room (hν : MomentLimit ν) (ha : 0 < a₀) (hb : b₀ < 1)
    (hα : 0 ≤ α) (hγ : 0 ≤ γ) (hγ' : 0 ≤ γ₀) (hβ : β < a₀) :
    ∀ᶠ n in atTop, ∀ (S : Finset ℕ) (r₀ : ℕ → ℚ),
      (∀ j ∈ S, (r₀ j:ℝ) ∈ Icc ((dyadicSize n)^b₀) ((dyadicSize n)^a₀)) →
      MarkRoom ν (meshSteepness α (dyadicSize n)) (meshEntrance ν (1/5) γ n)
        (meshPrice ν (1/5) γ₀ n) ((dyadicSize n)^β) S r₀ := by
  filter_upwards [dyadic_gap_power hβ (by norm_num : (0:ℝ) ≤ 13),
    mesh_record_width hν hb hγ,mesh_record_price hν hb hγ' (by norm_num : (0:ℝ) ≤ 4),
    mesh_local_slope hν hα ha] with n ht hw hp hl
  intro S r₀ h j hj
  obtain ⟨hd,hu⟩ := h j hj
  have he := (Real.rpow_pos_of_pos (dyadicSize_pos n) b₀).trans_le hd
  have hf := hu.trans (Real.rpow_le_one (dyadicSize_pos n).le (dyadicSize_le n) ha.le)
  exact ⟨(mul_le_mul_of_nonneg_left hu (by norm_num)).trans ht,hw _ hd hf,hp _ hd hf,hl _ he hu⟩

theorem MarkRoom.valid (h : MarkRoom ν ℓ d B D S r₀) (hk : k ∈ S) (hr : 0 < r₀ k)
    (ht : D < (meshSiteTime o₀:ℝ)) :
    centerValid (r₀ k) (meshCenter ν (r₀ k) o₀) := by
  have hu : meshSiteTime o₀ ∈ Icc (0:ℚ) 1 := hatTime_mem (by positivity) _
  exact markCenter_ready hr (by exact_mod_cast ((h k hk).1.trans ht.le)) hu.2 _ _

end FPP3
