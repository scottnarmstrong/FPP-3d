module

public import FPP3.Braids.GlobalEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform short-duration error over compact time and endpoint sets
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}

theorem enlargedBudget_tendsto (hα : 0 < α) (C v : ℝ) (m : ℕ) :
    Tendsto (fun n => enlargedBudget α C v m n) atTop (𝓝 0) := by
  have hp := tendsto_pow_atTop_nhds_zero_of_lt_one (dyadicRatio_pos α).le (dyadicRatio_lt hα)
  have ht := (dyadic_summable hα).tendsto_atTop_zero
  have hh := ((hp.const_mul (v+16*(m:ℝ))).add (ht.const_mul (16:ℝ))).const_mul
    (interpolationFactor α C)
  simp only [mul_zero,add_zero] at hh
  refine hh.congr' (Eventually.of_forall fun n => ?_)
  dsimp only [Function.comp_apply]
  rw [enlargedBudget_eq]
  ring

def SmallCorrection (X : RationalField) (a b : ℚ) : Prop :=
  ∀ H ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ d e : ℚ, a ≤ d → d < e → e ≤ b → (e:ℝ)-(d:ℝ) ≤ δ →
      ∀ x y, ‖x‖ ≤ H → ‖y‖ ≤ H → |rationalError X d e x y| ≤ ε

theorem RationalInterpolation.small (h : RationalInterpolation X o α C v) (hα : 0 < α) :
    SmallCorrection X o (o+1) := by
  intro H ε hε
  obtain ⟨m,hm⟩ := pow_unbounded_of_one_lt H (by norm_num : (1:ℝ)<2)
  obtain ⟨n,hn⟩ := ((enlargedBudget_tendsto hα C v m).eventually (ge_mem_nhds hε)).exists
  exact ⟨dyadicSize n,dyadicSize_pos n,fun d e ha hde hb ht x y hx hy =>
    (h m n d e ha hde hb ht x y (hx.trans hm.le) (hy.trans hm.le)).trans hn⟩


theorem SmallCorrection.join (h : SmallCorrection X a u) (h' : SmallCorrection X l b)
    (hu : l < u) : SmallCorrection X a b := by
  intro H ε hε
  obtain ⟨r,hr,h₁⟩ := h H ε hε
  obtain ⟨s,hs,h₂⟩ := h' H ε hε
  have ht : 0 < (u:ℝ)-l := sub_pos.mpr (by exact_mod_cast hu)
  refine ⟨min (((u:ℝ)-(l:ℝ))) (min r s),by positivity,?_⟩
  intro d e ha hde hb he
  obtain ⟨hδ,hδ'⟩ := le_min_iff.mp he
  rcases le_or_gt e u with h | h
  · exact h₁ d e ha hde h (hδ'.trans (min_le_left _ _))
  have hl : (l:ℝ) ≤ d := by linarith only [hδ,show (u:ℝ)<e by exact_mod_cast h]
  exact h₂ d e (by exact_mod_cast hl) hde hb (hδ'.trans (min_le_right _ _))

theorem global_small_correction (h : ∀ o : ℚ, SmallCorrection X o (o+1)) (a b : ℚ) :
    SmallCorrection X a b := by
  have hi (n : ℕ) : SmallCorrection X a (a+n/2+1) := by
    induction n with
    | zero => simpa only [Nat.cast_zero,zero_div,add_zero] using h a
    | succ n ih =>
      exact ih.join (h (a+(n+1:ℕ)/2)) (by push_cast; linarith)
  obtain ⟨n,hn⟩ := exists_nat_ge (2*(b-a))
  intro H ε hε
  obtain ⟨δ,hδ,hr⟩ := hi n H ε hε
  exact ⟨δ,hδ,fun d e ha hde hb => hr d e ha hde (by linarith only [hb,hn])⟩

theorem InterpolatedLimit.small_correction (hν : InterpolatedLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ a b : ℚ, SmallCorrection X a b := by
  obtain ⟨C,_,hh⟩ := hν.unit_control
  filter_upwards [hh] with X hX
  refine global_small_correction fun o => ?_
  obtain ⟨v,_,h⟩ := hX o
  exact h.small (by norm_num)

end FPP3
