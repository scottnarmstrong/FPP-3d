module

public import FPP3.Braids.JoinEnvelope
public import FPP3.Braids.ContinuumInterpolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Global bounds over every finite time window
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

def GlobalEnvelope (X : RationalField) : Prop :=
  ∀ a b : ℚ, ∃ K : ℝ, 0 ≤ K ∧ LinearEnvelope X a b K

theorem finite_envelope (hX : RationalComposes X)
    (h : ∀ o : ℚ, ∃ K : ℝ, 0 ≤ K ∧ LinearEnvelope X o (o+1) K)
    (o : ℚ) (n : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ LinearEnvelope X o (o+n) K := by
  induction n with
  | zero =>
    refine ⟨0,le_rfl,?_⟩
    intro s t hs hst ht
    rw [Nat.cast_zero,add_zero] at ht
    exact (hst.not_ge (ht.trans hs)).elim
  | succ n ih =>
    obtain ⟨K,hK,hl⟩ := ih
    obtain ⟨L,hL,hr⟩ := h (o+n)
    rw [Nat.cast_succ,← add_assoc]
    have hh : ((o + n + 1:ℚ):ℝ) - (o:ℝ) ≤ (n:ℝ)+1 := by push_cast; linarith
    have hk : 0 ≤ max K L := hK.trans (le_max_left _ _)
    have he := join_envelopes hX hk hh (by positivity)
      (hl.enlarge (le_max_left K L)) (hr.enlarge (le_max_right K L))
    exact ⟨_,by positivity,he⟩

theorem global_envelope (hX : RationalComposes X)
    (h : ∀ o : ℚ, ∃ K : ℝ, 0 ≤ K ∧ LinearEnvelope X o (o+1) K) :
    GlobalEnvelope X := by
  intro a b
  obtain ⟨n,hn⟩ := exists_nat_ge (b-a)
  obtain ⟨K,hK,he⟩ := finite_envelope hX h a n
  exact ⟨K,hK,fun s t hs hst ht => he s t hs hst (ht.trans (sub_le_iff_le_add'.mp hn))⟩

theorem InterpolatedLimit.unit_control (h : InterpolatedLimit ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ o : ℚ, ∃ v : ℝ, 0 ≤ v ∧ RationalInterpolation X o ((1:ℝ)/3) C v := by
  obtain ⟨C,hC,hh⟩ := h.2.2.2.2.2
  refine ⟨C,hC,ae_all_iff.mpr fun o => ?_⟩
  rw [ae_iff,← measureReal_eq_zero_iff]
  refine le_antisymm ?_ measureReal_nonneg
  have he : Tendsto (fun v : ℝ => 5000*exp (-v)) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_def] using (Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot).const_mul
      (5000:ℝ)
  refine ge_of_tendsto he ?_
  filter_upwards [eventually_ge_atTop (0:ℝ)] with v hv
  refine (measureReal_mono ?_).trans (hh o v hv)
  exact fun _ hx hi => hx ⟨v,hv,hi⟩

theorem InterpolatedLimit.global_envelope (h : InterpolatedLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), GlobalEnvelope X := by
  obtain ⟨C,hC,hh⟩ := h.unit_control
  filter_upwards [hh,h.1.1] with X hX hc
  refine FPP3.global_envelope hc fun o => ?_
  obtain ⟨v,hv,hi⟩ := hX o
  have hα : 0 < (1:ℝ)/3 := by norm_num
  have he := interpolationFactor_nonneg hα hC.le
  exact ⟨_,by positivity,rational_linear_envelope hα hC.le hv hi⟩

end FPP3
