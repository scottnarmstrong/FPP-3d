module

public import FPP3.Braids.LateSites
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All active sites are late and have disjoint near-minimizing prefixes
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


def LocalizedSites (X : RationalField) (n : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) (r d₀ B H : ℝ)
    (w w' : RationalTrajectory) : Prop :=
  ∀ j ≤ 2^n, 0 < j → ∀ k : BraidLabel,
    0 < siteMass (2^n) j ℓ 0 p e₀ ((2:ℝ)^n) d₀ B r w w' X k →
      H < (hatTime (2^n) (j-1):ℝ) ∧ RivalPrefixes X ℓ 0 p (hatTime (2^n) (j-1))
        (labelPosition r k) (2*d₀) (4*B)

theorem ProfilePowers.localized (h : ProfilePowers ν ρ α γ)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s) (ht : 0 ≤ t) (hβ : 0 < β) (M : ℝ) (hM : 0 ≤ M) :
    ∀ᶠ n in atTop, ∀ p : BraidSpace, s ≤ ‖p‖ → ‖p‖ ≤ t →
      ∀ P₀ P₁, Optimum ν (meshSteepness α (dyadicSize n)) 0 P₀ →
        Optimum ν (meshSteepness α (dyadicSize n)) p P₁ →
          (ν : Measure RationalField).real
            {X | ¬LocalizedSites X n (meshSteepness α (dyadicSize n)) p e₀
              (motionWidth ν ρ n) (meshEntrance ν ρ γ n) (meshPrice ν ρ (2*γ+1) n)
              ((dyadicSize n)^β) (P₀ X) (P₁ X)} ≤ (dyadicSize n)^M := by
  filter_upwards [h.site_ready hν hα hβ hs ht _ hM,(powerBound_const ht).dyadic_le,
    meshEntrance_small hν hr hγ zero_lt_one,
    meshEntrance_small hν hr hγ (by positivity : 0 < s/16),
    meshPrice_small hν hr (by positivity : 0 ≤ 2*γ+1) (by norm_num : (0:ℝ)<1/4)]
      with n hn ht' hd hd' hB
  intro p hp hp' P₀ P₁ hw hw'
  have hl := meshSteepness_one (by linarith only [hα] : 0 ≤ α) (dyadicSize_pos n) (dyadicSize_le n)
  refine le_trans ?_ hn
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hw.unique_free hν.1 hl,hw'.unique_free hν.1 hl] with X hu hu'
  intro h₀ hh
  exact h₀ (fun _ hj hj' _ hk => SiteReady.active hh hu hu' (by simpa using ht) hp'
    (by simpa using hp) hs ht' hl he (motionWidth_pos hν hr n)
    (meshEntrance_lower hν hr hγ n) hd hd' (meshPrice_pos hν hr _ _).le hB hj hj' hk)

end FPP3
