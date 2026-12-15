module

public import FPP3.Braids.GateAttainment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Monotonicity and the optimal arrival and departure profiles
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


theorem GateOptimum.profiles (hw : GateOptimum X ℓ p a S w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hs : IsCompact S) :
    Arrives X ℓ p a (w a) w ∧ Departs X a (w a) w := by
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split ht.1 ht.2 hw.2.2
  have hl := arrivalPrice_competitor hX hℓ p ht.1 hd
  have hr := departurePrice_competitor hX ht.2 he
  have hh := hw.through hc hX hℓ ht hs
  rw [throughPrice] at hh
  exact ⟨⟨rfl,hd.raise (by linarith only [hde,hr,hh])⟩,
    ⟨rfl,he.raise (by linarith only [hde,hl,hh])⟩⟩

theorem gateMinimum_antitone (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p : BraidSpace) (hs : IsCompact S) (hn : S.Nonempty)
    {U : Set BraidSpace} (hu : IsCompact U) (hsu : S ⊆ U) :
    gateMinimum X ℓ p a U ≤ gateMinimum X ℓ p a S := by
  obtain ⟨w,hw⟩ := gateOptimum_exists hc hX hℓ ht p hs hn
  exact (gateMinimum_le_through hc hX hℓ ht p hu (hsu hw.2.1)).trans_eq
    (hw.through hc hX hℓ ht hs)

theorem freeMinimum_le_gate (hc : RationalComposes X) (hX : GlobalEnvelope X)
    (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (p : BraidSpace) (hs : IsCompact S) (hn : S.Nonempty) :
    freeMinimum X ℓ p ≤ gateMinimum X ℓ p a S := by
  obtain ⟨w,hw⟩ := gateOptimum_exists hc hX (zero_le_one.trans hℓ) ht p hs hn
  exact (freeMinimum_le_action h hℓ p hw.2.2).trans_eq (sub_add_cancel _ _)

theorem FreeNear.gate_eq (hw : FreeNear X ℓ p 0 w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (hs : IsCompact S) (hx : w a ∈ S) :
    gateMinimum X ℓ p a S = freeMinimum X ℓ p :=
  le_antisymm ((gateMinimum_le_through hc hX (zero_le_one.trans hℓ) ht p hs hx).trans_eq
    (hw.through_eq hc hX h hℓ ht)) (freeMinimum_le_gate hc hX h hℓ ht p hs ⟨_,hx⟩)

theorem gateMinimum_empty (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ) :
    gateMinimum X ℓ p a ∅ = 0 := by
  simp [gateMinimum,gateCosts]

theorem gateStatistic_empty (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ)
    (A : RationalTrajectory → ℝ) : gateStatistic X ℓ p a ∅ A = 0 := by
  simp [gateStatistic,GateOptimum]

end FPP3
