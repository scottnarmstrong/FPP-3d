module

public import FPP3.Braids.PiecePrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reading each connector and each selected middle price from its own slab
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {G₀ : PieceRow N m} {v₁ : Fin N → ℕ → BraidSpace}

theorem cost_on_restriction (X : RationalField) (a b : ℚ) (x y : BraidSpace) :
    rationalCost (restrictRational a b X) a b x y = rationalCost X a b x y := by
  by_cases hab : a < b
  · have hs : (a:ℝ) ≤ stepStart (rationalStep a b hab) := le_rfl
    have ht : stepEnd (rationalStep a b hab) ≤ (b:ℝ) := le_rfl
    rw [rationalCost_apply _ hab,rationalCost_apply _ hab,restrictRational_eq hs ht]
  simp [rationalCost,hab]

theorem commonRows_left (τ : ℕ → ℚ) (S : Finset (Fin m))
    (V : RationalField × RationalField) (j : Fin N) :
    commonRows τ N S V (j,none) = restrictRational (τ j.val) ((1+τ j.val:ℚ):ℝ) V.1 := by
  rw [commonRows,resample_apply_of_notMem (show (j,none) ∉ exchangePieces N S by
    simp [exchangePieces])]
  rfl

theorem commonRows_right (τ : ℕ → ℚ) (S : Finset (Fin m))
    (V : RationalField × RationalField) (j : Fin N) :
    commonRows τ N S V (j,some none) =
      restrictRational ((2+τ j.val:ℚ):ℝ) (τ (j.val+1)) V.1 := by
  rw [commonRows,resample_apply_of_notMem (show (j,some none) ∉ exchangePieces N S by
    simp [exchangePieces])]
  rfl

theorem commonRows_middle (τ : ℕ → ℚ) (S : Finset (Fin m))
    (V : RationalField × RationalField) (j : Fin N) (i : Fin m) :
    commonRows τ N S V (j,some (some i)) =
      restrictRational (middleTimes (τ j.val) m i.val) (middleTimes (τ j.val) m (i.val+1))
        (exchangeFields S V i) := by
  have he : (j,some (some i)) ∈ exchangePieces N S ↔ i ∈ S := by simp [exchangePieces]
  by_cases hi : i ∈ S
  · rw [commonRows,resample_apply_of_mem (he.mpr hi),exchangeFields,ite_eq_left hi]
    rfl
  rw [commonRows,resample_apply_of_notMem (mt he.mp hi),exchangeFields,ite_eq_right hi]
  rfl

theorem piecePrice_commonRows (τ : ℕ → ℚ) (S : Finset (Fin m)) (V : RationalField × RationalField)
    (w : RationalTrajectory) (v : Fin N → ℕ → BraidSpace) :
    piecePrice τ (commonRows τ N S V) w v = detourPrice τ S V w v := by
  simp only [piecePrice,detourPrice,stepPrice,nodePrice,commonRows_left,commonRows_right,
    commonRows_middle,cost_on_restriction]

theorem cheapDetour_eq (τ : ℕ → ℚ) (N : ℕ) (S : Finset (Fin m)) (H D : ℝ) :
    cheapDetour τ N S H D = commonRows τ N S ⁻¹' discountedPieces τ N m H D := by
  ext V
  simp only [cheapDetour,discountedPieces,mem_preimage,mem_ofPred_eq,piecePrice_commonRows]

end FPP3
