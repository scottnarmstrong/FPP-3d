module

public import FPP3.Braids.ProfileConcatenation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All subpaths of a minimizing prefix or suffix are minimizing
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


theorem Arrives.split (hw : Arrives X ℓ p b y w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (ha : 0 ≤ a) (hab : a ≤ b) :
    Arrives X ℓ p a (w a) w ∧
    ActionLe X w (Icc a b) a b (arrivalPrice X ℓ p b y - arrivalPrice X ℓ p a (w a)) := by
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split ha hab hw.2
  have hh := arrivalPrice_extend hc hX hℓ p ha hab he
  rw [hw.1] at hh
  have hl := arrivalPrice_competitor hX hℓ p ha hd
  exact ⟨⟨rfl,hd.raise (by linarith only [hde,hh])⟩,he.raise (by linarith only [hde,hl])⟩

theorem Departs.split (hw : Departs X a x w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hab : a ≤ b) (hb : b ≤ 1) :
    ActionLe X w (Icc a b) a b (departurePrice X a x - departurePrice X b (w b)) ∧
      Departs X b (w b) w := by
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split hab hb hw.2
  have hh := departurePrice_extend hc hX hab hb hd
  rw [hw.1] at hh
  have hl := departurePrice_competitor hX hb he
  exact ⟨hd.raise (by linarith only [hde,hl]),⟨rfl,he.raise (by linarith only [hde,hh])⟩⟩

theorem Arrives.segment (hw : Arrives X ℓ p c z w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ c) :
    arrivalPrice X ℓ p b (w b) = arrivalPrice X ℓ p a (w a) + rationalCost X a b (w a) (w b) := by
  have hz := (hw.split hc hX hℓ (ha.trans hab.le) hb).1
  have hd := (hz.split hc hX hℓ ha hab.le).2
  have he := actionLe_link hd (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) hab
  refine le_antisymm (arrivalPrice_chord hc hX hℓ p ha hab _ _) ?_
  rw [rationalCost_apply _ hab]
  linarith only [he]

theorem Departs.segment (hw : Departs X c z w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (ha : c ≤ a) (hab : a < b) (hb : b ≤ 1) :
    departurePrice X a (w a) = rationalCost X a b (w a) (w b) + departurePrice X b (w b) := by
  have hz := (hw.split hc hX ha (hab.le.trans hb)).2
  have hd := (hz.split hc hX hab.le hb).1
  have he := actionLe_link hd (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) hab
  refine le_antisymm (departurePrice_chord hc hX hab hb _ _) ?_
  rw [rationalCost_apply _ hab]
  linarith only [he]

end FPP3
