module

public import FPP3.Braids.MoveTransfer
public import FPP3.Braids.FreeOptimizer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Near minimizers under a two-sided transfer of paths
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


theorem PassageTransfer.minimum (h : PassageTransfer X Y a b U C)
    (hx : TypicalField X) (hy : TypicalField Y) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    freeMinimum Y ℓ p ≤ freeMinimum X ℓ p + C := by
  obtain ⟨w,hw⟩ := freeOptimizer_exists hx.1.1 hx.2 hℓ p
  have he := (freeNear_iff_action hx.1.1 hx.2 hℓ).mp hw
  obtain ⟨w',hh,h'⟩ := h _ _ zero_le_one _ _ he
  have hu := freeMinimum_le_action hy.2 hℓ p h'
  simp only [initialPrice,hh.1] at hu
  linarith only [hu]

theorem PassageTransfer.near (h : PassageTransfer X Y a b U C)
    (h' : PassageTransfer Y X a b U K)
    (hx : TypicalField X) (hy : TypicalField Y) (hℓ : 1 ≤ ℓ)
    (hw : FreeNear X ℓ p₀ V w) (hd : V+C+K ≤ D) :
    ∃ w', PathChange a b 0 1 U w w' ∧ FreeNear Y ℓ p₀ D w' := by
  have he := (freeNear_iff_action hx.1.1 hx.2 hℓ).mp hw
  obtain ⟨w',hh,hu⟩ := h _ _ zero_le_one _ _ he
  refine ⟨w',hh,freeNear_of_action hy.2 hℓ (hu.raise ?_)⟩
  simp only [initialPrice,hh.1]
  linarith only [h'.minimum hy hx hℓ p₀,hd]

theorem ControlledMove.near (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 8 ≤ H) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hε : ε ≤ 1) (hζ : ζ ∈ Icc (0:ℝ) 1) (he : markError L₀ H ≤ H)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hw : FreeNear X ℓ p₀ V w) (hd : V+10*M*localGauge ν r ≤ D) :
    let y := markCenter r (localWidth ν r) t z
    ∃ w', PathChange (markStart r y) (markStop r y) 0 1 (replacementBall ν r L₀ M y) w w' ∧
      FreeNear Z₀ ℓ p₀ D w' := by
  obtain ⟨hl,hu⟩ := h.transfer hν hr' hL ht hH hM hy hε hζ he hx
  exact hl.near hu hx h.1.2.1 hℓ hw (by linarith only [hd])

end FPP3
