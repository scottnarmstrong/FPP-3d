module

public import FPP3.Braids.DyadicSubadditivity
public import FPP3.Braids.ShellRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joining bounds on adjacent time windows
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}


def TimeCeiling (F : ℚ → ℚ → ℝ) (a b s t : ℚ) (C : ℝ) : Prop :=
  ∀ u v : ℚ, a ≤ u → u < v → v ≤ b → s ≤ u → v ≤ t → F u v ≤ C

theorem TimeCeiling.join (h : TimeCeiling F a b s t C) (h' : TimeCeiling F a b t l D)
    (hf : TimeSubadditive F a b) (hC : 0 ≤ C) (hD : 0 ≤ D) :
    TimeCeiling F a b s l (C+D) := by
  intro u v ha huv hb hs hl
  rcases le_or_gt v t with hv | hv
  · exact (h u v ha huv hb hs hv).trans (le_add_of_nonneg_right hD)
  rcases le_or_gt t u with hu | hu
  · exact (h' u v ha huv hb hu hl).trans (le_add_of_nonneg_left hC)
  exact (hf.2 _ _ _ ha hu.le hv.le hb).trans
    (add_le_add (h _ _ ha hu (hv.le.trans hb) hs le_rfl)
      (h' _ _ (ha.trans hu.le) hv hb le_rfl hl))

theorem TimeCeiling.enlarge (h : TimeCeiling F a b s t C) (hc : C ≤ D) :
    TimeCeiling F a b s t D :=
  fun u v ha huv hb hs ht => (h u v ha huv hb hs ht).trans hc

theorem TimeCeiling.shell (hf : TimeSubadditive F a b) (hC : 0 ≤ C) (hD : 0 ≤ D)
    (h : TimeCeiling F a b (-shellRadius r (j+1)) (shellRadius r (j+1)) C)
    (hh : ∀ σ : Bool, ∀ u v : ℚ, a ≤ u → v ≤ b → OnShell r j σ u v → F u v ≤ D) :
    TimeCeiling F a b (-shellRadius r j) (shellRadius r j) (C+2*D) := by
  have hn : TimeCeiling F a b (-shellRadius r j) (-shellRadius r (j+1)) D := by
    intro u v ha huv hb hs ht
    refine hh true u v ha hb ⟨?_,huv,?_⟩
    · simpa [shellLeft] using hs
    rw [shellRadius_half] at ht
    norm_num [shellRight]
    linarith only [ht]
  have hp : TimeCeiling F a b (shellRadius r (j+1)) (shellRadius r j) D := by
    intro u v ha huv hb hs ht
    refine hh false u v ha hb ⟨?_,huv,?_⟩
    · rw [shellRadius_half] at hs
      norm_num [shellLeft]
      linarith only [hs]
    simpa [shellRight] using ht
  exact ((hn.join h hf hD hC).join hp hf (add_nonneg hD hC) hD).enlarge (by linarith)

end FPP3
