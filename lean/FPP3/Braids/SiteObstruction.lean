module

public import FPP3.Braids.SiteGap
public import FPP3.Braids.LateSites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Strictly positive expected mass on the dyadic obstruction sequence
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem dyadic_cost_small (hε : 0 < ε) (C : ℝ) :
    ∀ᶠ n in atTop, C / (((2^n:ℕ):ℝ)^2) < ε/2 := by
  have hh : Tendsto (fun n => C*(dyadicSize n)^2) atTop (𝓝 0) := by
    simpa using (dyadicSize_tendsto.pow 2).const_mul C
  filter_upwards [hh.eventually (gt_mem_nhds (half_pos hε))] with n hn
  simpa only [Nat.cast_pow,Nat.cast_ofNat,dyadicSize,inv_pow,div_eq_mul_inv] using hn

def SiteObstruction (ν : ProbabilityMeasure RationalField) (e₀ : BraidSpace) (s t ε : ℝ)
    (ρ α γ : ℝ) (n : ℕ) : Prop :=
  let ℓ := meshSteepness α (dyadicSize n)
  let d₀ := meshEntrance ν ρ γ n
  let B := meshPrice ν ρ (2*γ+1) n
  ∃ r ∈ Ioo s t, ∀ P₀ P₁, Optimum ν ℓ 0 P₀ → Optimum ν ℓ (r • e₀) P₁ →
    ε < siteSum ν (2^n) ℓ (r • e₀) e₀ d₀ B (motionWidth ν ρ n) P₀ P₁

theorem ProfilePowers.site_gap (h : ProfilePowers ν ρ α γ)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s) (hst : s < t) (hε : 0 < ε) :
    ∀ᶠ n in atTop, DyadicObstruction ν e₀ s t ε α 14 n →
      SiteObstruction ν e₀ s t (ε/2) ρ α γ n := by
  have hα' : 0 ≤ α := by linarith
  have ht := hs.le.trans hst.le
  have hu := h.site_ready hν hα zero_lt_one hs ht ((16:ℕ):ℝ) (by positivity)
  filter_upwards [h.residual hν hr hα' he hs hst hε,hu,
    meshEntrance_small hν hr hγ zero_lt_one,
    meshPrice_small hν hr (by positivity : 0 ≤ 2*γ+1) zero_lt_one,
    dyadic_steepness_upper hα',(powerBound_const ht).dyadic_le,
    dyadic_cost_small hε (residualMoment ν t)] with n hn hn' hd hb hl ht' hc
  intro ho
  obtain ⟨r,hrr,hh⟩ := hn ho (meshPrice ν ρ (2*γ+1) n)
  refine ⟨r,hrr,fun P₀ P₁ hw hw' => ?_⟩
  have hp : ‖r • e₀‖ ≤ t := by
    rw [norm_smul,he,Real.norm_eq_abs,abs_of_pos (hs.trans hrr.1),mul_one]
    exact hrr.2.le
  have hℓ := meshSteepness_one hα' (dyadicSize_pos n) (dyadicSize_le n)
  have heq : ((2^n:ℕ):ℝ) = (2:ℝ)^n := by simp
  have h₀ := motionWidth_pos hν hr n
  have h₁ := meshEntrance_lower hν hr hγ n
  have h₂ := meshPrice_pos hν hr (2*γ+1) n
  have hg := hh P₀ P₁ hw hw'
  rw [← heq] at hg
  rw [dyadicSize_nat_power] at hn'
  refine lt_trans (show ε/2 < ε - residualMoment ν t / (((2^n:ℕ):ℝ)^2) by linarith only [hc])
    (siteSum_lower hν.1 hw hw' hℓ he (by positivity) (hl.trans_eq heq.symm) h₀ h₁ hd
      h₂.le hb hp (ht'.trans_eq heq.symm) (fun j hj _ => ?_) hg)
  exact (winnerWindow_failure hw hw' hν.1 hℓ hp (h₀.le.trans h₁) hd hj _ _).trans hn'

end FPP3
