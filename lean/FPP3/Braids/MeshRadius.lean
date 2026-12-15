module

public import FPP3.Braids.DyadicVelocity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The deterministic cutoff absorbs all profile optimizer radii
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


theorem powerBound_meshBudget (hK : 0 ≤ K) :
    PowerBound (fun t => K*(1+(1+t*Real.log 2)^2)) :=
  (powerBound_const hK).mul (powerBound_one.add (powerBound_dyadicLog.pow 2))

theorem mesh_base_radius (hK : 0 ≤ K) :
    ∀ᶠ n : ℕ in atTop,
      4*gateRadius 2 0 2 (meshBudget K (dyadicSize n)) ≤ (2:ℝ)^n := by
  have hh := powerBound_gateRadius powerBound_two powerBound_two (powerBound_meshBudget hK) 0
  filter_upwards [((powerBound_const (by norm_num : (0:ℝ) ≤ 4)).mul hh).dyadic_le] with n hn
  rwa [meshBudget,dyadic_meshLog]

theorem mesh_radius (hK : 1 ≤ K) (hα : 0 ≤ α) :
    ∀ᶠ n : ℕ in atTop, ∀ p : BraidSpace, ‖p‖ ≤ 2*(2:ℝ)^n →
      gateRadius (meshSteepness α (dyadicSize n)) p (2*(2:ℝ)^n) (meshBudget K (dyadicSize n)) ≤
        (2:ℝ)^(4*n) := by
  filter_upwards [mesh_base_radius (zero_le_one.trans hK),dyadic_steepness_upper hα] with n hn hl
  intro p hp
  have hs : 1 ≤ (2:ℝ)^n := one_le_pow₀ (by norm_num)
  have he : ((2*2^n:ℕ):ℝ) = 2*(2:ℝ)^n := by push_cast; rfl
  have hu := gateRadius_growth (N:=2*2^n) (by rw [he]; linarith only [hs])
    (zero_le_one.trans (meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n)))
    (by rw [he]; linarith only [hl,hs]) (by positivity : 0 ≤ 2*(2:ℝ)^n)
    he.symm.le (hp.trans_eq he.symm) (zero_le_one.trans (one_le_meshBudget hK (dyadicSize n)))
  rw [he] at hu
  have ht := mul_le_mul_of_nonneg_left hn (sq_nonneg ((2:ℝ)^n))
  have hr := pow_le_pow_right₀ hs (by decide : 3 ≤ 4)
  rw [Nat.mul_comm 4 n,pow_mul]
  linarith only [hu,ht,hr]

end FPP3
