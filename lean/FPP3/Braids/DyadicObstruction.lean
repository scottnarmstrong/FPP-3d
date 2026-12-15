module

public import FPP3.Braids.PersistentMeshGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The obstruction on dyadic meshes with the diameter and entrance controls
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


def DyadicObstruction (ν : ProbabilityMeasure RationalField) (e₀ : BraidSpace) (s t ε : ℝ)
    (α M : ℝ) (n : ℕ) : Prop :=
  let h := dyadicSize n
  let ℓ := meshSteepness α h
  MeshGap ν e₀ s t ε ℓ (2^n) ∧
  (ν : Measure RationalField).real {X | ¬ InitialControl X α h t (s/8)} ≤ h^M ∧
  ∀ p : BraidSpace, ‖p‖ ≤ t →
    (ν : Measure RationalField).real
      (freeSpread ℓ p (h^((3:ℝ)/20)) (h^((1:ℝ)/100))) ≤ h^((1:ℝ)/20)

theorem dyadic_obstruction (hν : InterpolatedLimit ν) (he : ‖e₀‖ = 1) :
    ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧
      ∀ α M : ℝ, 2 < α → 0 ≤ M → ∀ᶠ n in atTop,
        DyadicObstruction ν e₀ s t ε α M n := by
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := persistent_mesh_gap hν he
  refine ⟨s,t,ε,hs,hst,hε,?_⟩
  intro α M hα hM
  have ht := hs.le.trans hst.le
  have hα' : 0 < α := by linarith
  have hi := initial_control hν hα ht (div_pos hs (show (0:ℝ) < 8 by norm_num))
  have hd := free_diameter hν hα'.le ht zero_lt_one zero_lt_one
  filter_upwards [dyadicSize_small.eventually ((meshSteepness_tendsto hα').eventually hh),
    dyadicSize_small.eventually (hi M hM),dyadicSize_small.eventually hd] with n hn hi' hd'
  have hg := hn (2^n) (by positivity)
  refine ⟨hg,hi',fun p hp => ?_⟩
  simpa only [one_mul] using hd' _ hg.1 le_rfl p hp

end FPP3
