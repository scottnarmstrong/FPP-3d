module

public import FPP3.Braids.TestSpacing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability at a larger cylinder from an unalarmed smaller move
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}


theorem TestSpacing.stable (hs : TestSpacing ν L₀ M Λ τ₀ δ r r')
    (hν : MomentLimit ν) (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hR : 1 ≤ R) (hΛ : 0 ≤ Λ) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hr : 0 < r) (hr' : 0 < r')
    (hu : (r:ℝ) ≤ 1) (hu' : (r':ℝ) ≤ 1)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hy' : centerValid r' (markCenter r' (localWidth ν r') t z))
    (hM : H ≤ M) (hl : MarkLevel L₀ H ε ζ θ)
    (hm : ControlledMove ν hr' H ε ζ L₀ t z X Y Z₀)
    (hg : Z₀ ∉ familyAlarm ν ℓ p₀ R (K+3) τ₀ δ r (markCenter r (localWidth ν r) t z)) :
    PairStable ν X ℓ p₀ R K Λ τ₀ δ r (markCenter r (localWidth ν r) t z) := by
  obtain ⟨h₁,h₂,h₃,T,h₄,h₅,h₆⟩ := hs
  have hw := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) hu
  have hw' := localWidth_pos hν (by exact_mod_cast hr' : (0:ℝ) < r') hu'
  obtain ⟨ha,hb⟩ := markCenter_time_inside hr' hr h₁ (localWidth ν r') (localWidth ν r) t z
  obtain ⟨hH,_,_,hε,hζ,_,he,_⟩ := hl
  obtain ⟨hf,hh⟩ := hm.transfer hν hu' hL ht hH hM hy' hε.le hζ he hx
  let y := markCenter r (localWidth ν r) t z
  let y' := markCenter r' (localWidth ν r') t z
  have hi : TestMove ν X Z₀ R (5*M*localGauge ν r') r y
      (markStart r' y') (markStop r' y') (replacementBall ν r' L₀ M y') := by
    refine ⟨hf,hh,ha,hb,?_⟩
    intro x hx'
    rw [localPoint_norm hw,div_le_iff₀ hw]
    have hg' := (dist_triangle x (testPoint ν r' y') (testPoint ν r y)).trans
      (add_le_add (mem_closedBall.mp hx') (markCenter_distance hw' hw r' r t z))
    refine (hg'.trans h₂).trans ?_
    exact mul_le_mul_of_nonneg_right (by linarith only [hR]) hw.le
  exact hi.pair hν hx hm.1.2.1 hℓ (zero_le_one.trans hR) hΛ hr hu hy h₃
    ((mark_duration _ _).trans h₄) h₅ h₆ hg

end FPP3
