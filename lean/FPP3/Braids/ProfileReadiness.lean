module

public import FPP3.Braids.MeshProfiles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic sufficient event for all profile tests on one mesh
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
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem mesh_test_radius (hn : 2 ≤ n) : 2*(2:ℝ)^n ≤ (2:ℝ)^(4*n) := by
  rw [← pow_succ']
  exact pow_le_pow_right₀ (by norm_num) (by omega)

theorem profile_readiness (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hα : 0 ≤ α) (hβ : 0 ≤ β) (hK : 1 ≤ K)
    (hv : ∀ᶠ n : ℕ in atTop, meshSteepness α (dyadicSize n) ≤ meshVelocity ν ρ β n) :
    ∃ γ : ℝ, 0 ≤ γ ∧ ∀ᶠ n : ℕ in atTop,
      arcMotion (n-2) (meshVelocity ν ρ β n) ≤ meshEntrance ν ρ γ n/8 ∧
      ∀ X, RegularField X → UnitEnvelope X (meshBudget K (dyadicSize n)) →
        MotionBudget X n ((2:ℝ)^(4*n)) (meshVelocity ν ρ β n) →
        MeshProfiles X n (meshSteepness α (dyadicSize n)) (meshEntrance ν ρ γ n)
          (meshPrice ν ρ (2*γ+1) n) := by
  obtain ⟨γ,hγ,hd⟩ := entrance_allowance hν hr hβ
  refine ⟨γ,hγ,?_⟩
  have hh := (meshLog_tendsto.comp dyadicSize_small).eventually
    (eventually_ge_atTop (1600:ℝ))
  filter_upwards [hd,hv,hh,mesh_radius hK hα,eventually_ge_atTop (2:ℕ)] with n hd' hv' hl hc hn
  have hℓ := meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n)
  have he := price_allowance hν hr hγ hn hl ((zero_le_one.trans hℓ).trans hv') hd'
  exact ⟨hd',fun _ hm hu hb => mesh_profile_test hm hu (one_le_meshBudget hK _) hn hℓ
    (mesh_test_radius hn) hc hb hv' hd' he⟩

end FPP3
