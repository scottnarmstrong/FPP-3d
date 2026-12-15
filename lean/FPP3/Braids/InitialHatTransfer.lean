module

public import FPP3.Braids.InitialHatControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Agreement with the conditionally independent initial mixed moment
-/

public section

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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}


theorem initial_hat_transfer (hν : InterpolatedLimit ν) (hN : 0 < N)
    (hℓ : 1 ≤ meshSteepness α h₀) (ht : 1/(N:ℝ) ≤ h₀)
    (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R) (hδ : 0 < δ) (hs : 5*δ ≤ dist p q)
    (hw : Optimum ν (meshSteepness α h₀) q P₀) (e₀ : BraidSpace) :
    TransferOn N 0 (fun X => InitialControl X α h₀ R δ)
      (fun X => freeMinimum X (meshSteepness α h₀) p *
        hatDot N 0 (meshSteepness α h₀) q e₀ (P₀ X))
      (fun z => freeMinimum z.1 (meshSteepness α h₀) p *
        hatDot N 0 (meshSteepness α h₀) q e₀ (P₀ z.2)) ν := by
  obtain ⟨Q,hQ,hc⟩ := initial_hat_coupling hν hN hδ hs
  obtain ⟨P₁,_,hu⟩ := free_optimizer_measurable hν hℓ p
  have hh := hν.regular.and (hν.unit_budget.and (hw.2.and hu))
  refine ⟨Q,hQ,?_⟩
  filter_upwards [hc,hQ.1.quasiMeasurePreserving.ae hh,
    hQ.left.quasiMeasurePreserving.ae hh,hQ.right.quasiMeasurePreserving.ae hh,
    hQ.right.quasiMeasurePreserving.ae (free_unique hν.perturbation hℓ q)] with z hz hx hy hz' he
  intro h₁ h₂ h₃
  have ha := (hz.1.initial hx.1 hy.1 hx.2.1 hy.2.1 hN hℓ ht hp
    hx.2.2.2 hy.2.2.2 h₁ h₂).1
  have hb := (hz.2.initial hx.1 hz'.1 hx.2.1 hz'.2.1 hN hℓ ht hq
    hx.2.2.1 hz'.2.2.1 h₁ h₃).2
  exact congrArg₂ (· * ·) ha (hatDot_eqOn hN (he _ _ hb hz'.2.2.1) _ _ _ _)

end FPP3
