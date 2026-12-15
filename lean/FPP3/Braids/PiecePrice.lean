module

public import FPP3.Braids.PieceRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Openness of the discounted detour event in the restricted data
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

noncomputable def piecePrice (τ : ℕ → ℚ) (G : PieceRow N m)
    (w : RationalTrajectory) (v : Fin N → ℕ → BraidSpace) : ℝ :=
  ∑ j : Fin N, (rationalCost (G (j,none)) (τ j.val) (1+τ j.val) (w (τ j.val)) (v j 0) +
    nodePrice (middleTimes (τ j.val) m) (fun i => G (j,some (some i))) (v j) +
    rationalCost (G (j,some none)) (2+τ j.val) (τ (j.val+1)) (v j m) (w (τ (j.val+1))))

def discountedPieces (τ : ℕ → ℚ) (N m : ℕ) (H D : ℝ) : Set (PieceRow N m) :=
  {G | ∃ (w : RationalTrajectory) (v : Fin N → ℕ → BraidSpace),
    ‖w (τ 0)‖ ≤ H ∧ ‖w (τ N)‖ ≤ H ∧ piecePrice τ G w v < D}

theorem piece_cost_continuous (j : PieceIndex N m) (a b : ℚ) (x y : BraidSpace) :
    Continuous (fun G : PieceRow N m => rationalCost (G j) a b x y) := by
  by_cases hab : a < b
  · exact (rationalCost_continuous hab x y).comp (continuous_apply j)
  simp only [rationalCost,dite_eq_right hab]
  exact continuous_const

theorem piecePrice_continuous (τ : ℕ → ℚ) (m : ℕ)
    (w : RationalTrajectory) (v : Fin N → ℕ → BraidSpace) :
    Continuous (fun G : PieceRow N m => piecePrice τ G w v) := by
  refine continuous_finsetSum _ (fun j _ => Continuous.add (Continuous.add ?_ ?_) ?_)
  · exact piece_cost_continuous (j,none) _ _ _ _
  · exact continuous_finsetSum _ fun i _ => piece_cost_continuous (j,some (some i)) _ _ _ _
  exact piece_cost_continuous (j,some none) _ _ _ _

theorem discountedPieces_open (τ : ℕ → ℚ) (N m : ℕ) (H D : ℝ) :
    IsOpen (discountedPieces τ N m H D) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro G ⟨w,v,h₀,h₁,h⟩
  exact ⟨{G | piecePrice τ G w v < D},fun _ hh => ⟨w,v,h₀,h₁,hh⟩,
    isOpen_lt (piecePrice_continuous τ m w v) continuous_const,h⟩

theorem discountedPieces_measurable (τ : ℕ → ℚ) (N m : ℕ) (H D : ℝ) :
    MeasurableSet (discountedPieces τ N m H D) :=
  (discountedPieces_open τ N m H D).measurableSet

end FPP3
