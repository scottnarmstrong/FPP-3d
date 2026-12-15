module

public import FPP3.Braids.LocalFreeOptimizer
public import FPP3.Braids.InitialControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Keeping the first hat support inside two separated starting balls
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


theorem InitialControl.hat (h : InitialControl X α h₀ R δ) (hN : 0 < N)
    (ht : 1/(N:ℝ) ≤ h₀) (hp : ‖p‖ ≤ R) (hw : FreeNear X (meshSteepness α h₀) p 0 w) :
    ∀ t ∈ Icc (hatTime N (0-1)) (hatTime N (0+1)), w t ∈ closedBall p (2*δ) := by
  intro t hh
  have he : (hatTime N 1:ℝ) = 1/(N:ℝ) := by
    simpa only [hatTime_zero,Rat.cast_zero,sub_zero] using hatTime_step hN
  have hu : t ∈ Icc (0:ℚ) 1 :=
    ⟨(hatTime_mem hN _).1.trans hh.1,hh.2.trans (hatTime_mem hN _).2⟩
  have hl : (t:ℝ) ≤ hatTime N 1 := by exact_mod_cast hh.2
  exact mem_closedBall.mpr ((h p hp w (hw.increase zero_le_one)).2 t hu
    (hl.trans (he.trans_le ht))).le

theorem initial_hat_coupling (hν : InterpolatedLimit ν) (hN : 0 < N)
    (hδ : 0 < δ) (hp : 5*δ ≤ dist p q) :
    ∃ Q : Measure FieldTriple, LocalPair ν N 0 Q ∧
      ∀ᵐ z ∂Q, SameLocalHat N 0 (closedBall p (2*δ)) z.1 z.2.1 ∧
        SameLocalHat N 0 (closedBall q (2*δ)) z.1 z.2.2 := by
  refine local_hat_coupling hν hN (Nat.zero_le _) isClosed_closedBall isClosed_closedBall
    (show 0 < δ/4 by positivity) ?_
  intro x hx y hy
  have hx' := mem_closedBall.mp hx
  rw [dist_comm x p] at hx'
  linarith only [hx',mem_closedBall.mp hy,dist_triangle p x q,dist_triangle x y q,hδ,hp]

theorem SameLocalHat.initial (hh : SameLocalHat N 0 (closedBall p (2*δ)) X Y)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hN : 0 < N)
    (hℓ : 1 ≤ meshSteepness α h₀) (ht : 1/(N:ℝ) ≤ h₀) (hp : ‖p‖ ≤ R)
    (hw : FreeNear X (meshSteepness α h₀) p 0 w) (hw' : FreeNear Y (meshSteepness α h₀) p 0 w')
    (hd : InitialControl X α h₀ R δ) (hd' : InitialControl Y α h₀ R δ) :
    freeMinimum X (meshSteepness α h₀) p = freeMinimum Y (meshSteepness α h₀) p ∧
      FreeNear Y (meshSteepness α h₀) p 0 w :=
  hh.free_transfer hX hY hx hy hN (Nat.zero_le _) hℓ hw hw'
    (hd.hat hN ht hp hw) (hd'.hat hN ht hp hw')

end FPP3
