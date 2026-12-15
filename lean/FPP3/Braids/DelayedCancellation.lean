module

public import FPP3.Braids.TiltResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential cancellation from a linear supply of conditional copies
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}
variable {P₀ : ℕ → Ω → ℝ}


theorem tilt_cost (hn : 1 ≤ n) (hθ : 0 ≤ θ) (he : 0 ≤ e)
    (hc : c ∈ Icc (0:ℝ) 1) :
    c*((n:ℝ)+1)*(1+θ)^(n+1)*e + e + ((n:ℝ)+1)*e ≤
      ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*e := by
  have hh : (1+θ)^(n+1) ≤ exp (2*θ*(n:ℝ)) := by
    refine (pow_le_pow_left₀ (by positivity : 0 ≤ 1+θ)
      ((add_comm _ _).le.trans (Real.add_one_le_exp θ)) (n+1)).trans ?_
    rw [← Real.exp_nat_mul,Real.exp_le_exp,Nat.cast_succ]
    have hn' : 1 ≤ (n:ℝ) := by exact_mod_cast hn
    linarith only [mul_le_mul_of_nonneg_right hn' hθ]
  have hp := Real.one_le_exp (x:=2*θ*(n:ℝ)) (by positivity)
  have h₁ := mul_le_mul (mul_le_of_le_one_left (by positivity : 0 ≤ (n:ℝ)+1) hc.2)
    hh (by positivity) (by positivity)
  have h₂ := mul_le_mul_of_nonneg_left hp (by positivity : 0 ≤ (n:ℝ)+2)
  linarith only [mul_le_mul_of_nonneg_right h₁ he,mul_le_mul_of_nonneg_right h₂ he]

theorem DelayedTrials.cancel (h : DelayedTrials μ f g n d ρ e)
    (ha : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (hρ : 0 ≤ ρ) (hn : 1 ≤ n) :
    |∫ x, f x ∂μ| ≤ exp (-(a*θ/2*ρ)*(n:ℝ)) * (∫ x, g x ∂μ) +
      ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*e := by
  obtain ⟨hf,hg,hf',he,P,Q,D,hD,hd,ht,hc⟩ := h
  have hs := ha.signed_iterate ht hf (n+1)
  have hr := ha.residual hθ ht hf hg hf' hD hc
  have hm := ha.mass_iterate hθ ht hg (fun x => (abs_nonneg _).trans (hf' x)) he (n+1)
  have ha' := ha.1
  have ht' := hθ.1
  have hu : exp (-(a*θ/2*ρ)*(n:ℝ)) ∈ Icc (0:ℝ) 1 :=
    ⟨(exp_pos _).le,Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
      (neg_nonpos.mpr (by positivity)) (Nat.cast_nonneg _))⟩
  have hv := mul_le_mul_of_nonneg_left hm hu.1
  rw [Nat.cast_succ] at hs hv
  linarith only [hs,hr,hd,hv,tilt_cost hn ht' he hu]

theorem TrialSeries.cancel (h : TrialSeries μ f g n N d u q e)
    (ha : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (hu : 0 ≤ u) (hq : 0 ≤ q)
    (hN : 0 < N) (hn : 1 ≤ n) :
    |∫ x, f x ∂μ| ≤ exp (-(a*θ/2*(u*q/(N:ℝ)))*(n:ℝ)) * (∫ x, g x ∂μ) +
      ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*e :=
  (h.delay hN hq).cancel ha hθ (by positivity) hn

end FPP3
