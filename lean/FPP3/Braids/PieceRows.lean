module

public import FPP3.Braids.BlockPieces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent restrictions on the full subdivision of all blocks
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

abbrev PieceIndex (N m : ℕ) := Fin N × BlockPiece m

abbrev PieceRow (N m : ℕ) := PieceIndex N m → RationalField

def pieceLeft (τ : ℕ → ℚ) (i : PieceIndex N m) : ℚ := pieceStart (τ i.1.val) i.2

def pieceRight (τ : ℕ → ℚ) (i : PieceIndex N m) : ℚ :=
  pieceEnd (τ i.1.val) (τ (i.1.val+1)) i.2

theorem piece_interiors (hm : 0 < m) (hτ : LargeBlocks τ N) :
    Pairwise (Function.onFun Disjoint fun i : PieceIndex N m =>
      Ioo (pieceLeft τ i:ℝ) (pieceRight τ i:ℝ)) := by
  rintro ⟨i,p⟩ ⟨j,q⟩ hij
  by_cases he : i = j
  · subst j
    exact piece_disjoint _ _ hm (show p ≠ q from fun h => hij (Prod.ext rfl h))
  exact (row_intervals_disjoint hτ.1 N he).mono
    (piece_subset hm (hτ.2 i.val i.isLt).1 p) (piece_subset hm (hτ.2 j.val j.isLt).1 q)

noncomputable def pieceRows (τ : ℕ → ℚ) (N m : ℕ) (X : RationalField) : PieceRow N m :=
  fun i => restrictRational (pieceLeft τ i) (pieceRight τ i) X

noncomputable def pieceLaw (ν : ProbabilityMeasure RationalField)
    (τ : ℕ → ℚ) (N m : ℕ) (i : PieceIndex N m) : Measure RationalField :=
  (ν : Measure RationalField).map (restrictRational (pieceLeft τ i) (pieceRight τ i))

instance pieceLaw_probability (ν : ProbabilityMeasure RationalField)
    (τ : ℕ → ℚ) (N m : ℕ) (i : PieceIndex N m) : IsProbabilityMeasure (pieceLaw ν τ N m i) :=
  (Measure.isProbabilityMeasure_map_iff
    (restrictRational_continuous (pieceLeft τ i) (pieceRight τ i)).measurable.aemeasurable).mpr
      inferInstance

theorem pieceRows_law (hi : RationalIndependent ν) (hm : 0 < m) (hτ : LargeBlocks τ N) :
    MeasurePreserving (pieceRows τ N m) (ν : Measure RationalField)
      (Measure.pi (pieceLaw ν τ N m)) := by
  have hh := hi (PieceIndex N m) (fun i => (pieceLeft τ i:ℝ)) (fun i => (pieceRight τ i:ℝ))
    (piece_interiors hm hτ)
  exact ⟨Measurable.of_eval (fun _ => (restrictRational_continuous _ _).measurable),
    hh.map_fun_eq_pi_map (fun _ => (restrictRational_continuous _ _).measurable.aemeasurable)⟩

def exchangePieces (N : ℕ) (S : Finset (Fin m)) : Set (PieceIndex N m) :=
  {i | ∃ j ∈ S, i.2 = some (some j)}

noncomputable def commonRows (τ : ℕ → ℚ) (N : ℕ) (S : Finset (Fin m))
    (V : RationalField × RationalField) : PieceRow N m :=
  resample (exchangePieces N S) (pieceRows τ N m V.2) (pieceRows τ N m V.1)

theorem commonRows_law (hi : RationalIndependent ν) (hm : 0 < m)
    (hτ : LargeBlocks τ N) (S : Finset (Fin m)) :
    MeasurePreserving (commonRows τ N S) (fieldPairLaw ν)
      (Measure.pi (pieceLaw ν τ N m)) := by
  have ht := pieceRows_law hi hm hτ
  have he := measurePreserving_swap_outside (pieceLaw ν τ N m) (exchangePieces N S)
  rw [Measure.infinitePi_eq_pi] at he
  exact measurePreserving_snd.comp (he.comp (ht.prod ht))

end FPP3
