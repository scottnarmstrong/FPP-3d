module

public import FPP3.Braids.ResidualSlope
public import FPP3.Braids.DyadicObstruction
public import FPP3.Braids.InitialCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive signed sum over the noninitial hats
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


def ResidualGap (ν : ProbabilityMeasure RationalField) (e₀ : BraidSpace) (s t ε : ℝ)
    (ℓ R d₀ B : ℝ) (N : ℕ) : Prop :=
  ∃ r ∈ Ioo s t, ∀ P₀ P₁, Optimum ν ℓ 0 P₀ → Optimum ν ℓ (r • e₀) P₁ →
    ε < ∑ j ∈ Finset.range N, ∫ X, residualSlope N (j+1) ℓ (r • e₀) e₀ R d₀ B P₀ P₁ X
      ∂(ν : Measure RationalField)

theorem ProfilePowers.residual (h : ProfilePowers ν ρ α γ)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hα : 0 ≤ α) (he : ‖e₀‖ = 1)
    (hs : 0 < s) (hst : s < t) (hε : 0 < ε) :
    ∀ᶠ n in atTop, DyadicObstruction ν e₀ s t ε α 14 n →
      ∀ B, ResidualGap ν e₀ s t ε (meshSteepness α (dyadicSize n))
        ((2:ℝ)^n) (meshEntrance ν ρ γ n) B (2^n) := by
  let C := 9 + 3*gatedMomentBound ν
  let T := 9 + 3*initialMomentBound ν t
  have hc : 0 ≤ C := by
    have := gatedMomentBound_nonneg ν
    unfold C
    positivity
  filter_upwards [h.cancellation hν hr hα 4,dyadic_steepness_upper hα,
    (powerBound_const (hs.le.trans hst.le)).dyadic_le,mesh_sum_error C T hε]
    with n hn hl ht hm
  intro hd B
  obtain ⟨⟨hℓ,hN,r,hrr,hh⟩,hi,_⟩ := hd
  refine ⟨r,hrr,fun P₀ P₁ hw hw' => ?_⟩
  have hp : ‖r • e₀‖ = r := by
    rw [norm_smul,he,Real.norm_eq_abs,abs_of_pos (hs.trans hrr.1),mul_one]
  have hpt := hp.le.trans hrr.2.le
  have hu : ((2^n:ℕ):ℝ) = (2:ℝ)^n := by simp
  have h₀ : |hatMoment ν (2^n) 0 (meshSteepness α (dyadicSize n)) (r • e₀) e₀ P₁| ≤
      T*(dyadicSize n)^4 := by
    have hi' : (ν : Measure RationalField).real
        {X | ¬InitialControl X α (dyadicSize n) t (s/8)} ≤
          1 / (((2^n:ℕ):ℝ)^(2*4+6)) := by
      rw [← dyadicSize_nat_power,show ((2*4+6:ℕ):ℝ) = 14 by norm_num]
      exact hi
    have hc₀ := initial_cancellation hν.1 hN hℓ (hl.trans_eq hu.symm)
      (by rw [hu,one_div,dyadicSize]) hpt (by positivity : 0 < s/8)
      (by rw [hp]; linarith [hrr.1]) hw' he 4 hi'
    exact hc₀.trans_eq (by rw [hu,dyadicSize,inv_pow,div_eq_mul_inv])
  have hb (j : ℕ) (hj : j ≤ 2^n) (hj' : 0 < j) :=
    hn j hj hj' 0 (r • e₀) e₀ (by simp) (hpt.trans ht) he B
  refine lt_trans ?_ (residual_sum hw hw' hν.1 hℓ he hN hl (hpt.trans ht)
    (mul_nonneg hc (pow_nonneg (dyadicSize_pos n).le 4)) (hh _ hw') h₀ hb)
  rw [hu]
  linarith only [hm]

end FPP3
