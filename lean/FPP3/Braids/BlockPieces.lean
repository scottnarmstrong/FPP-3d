module

public import FPP3.Braids.ClosePairDetour
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint time windows for the connectors and the exchangeable intervals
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

abbrev BlockPiece (m : ℕ) := Option (Option (Fin m))

def pieceStart (a : ℚ) : BlockPiece m → ℚ
  | none => a
  | some none => 2+a
  | some (some i) => middleTimes a m i.val

def pieceEnd (a b : ℚ) : BlockPiece m → ℚ
  | none => 1+a
  | some none => b
  | some (some i) => middleTimes a m (i.val+1)

def pieceInterior (a b : ℚ) (i : BlockPiece m) : Set ℝ :=
  Ioo (pieceStart a i:ℝ) (pieceEnd a b i:ℝ)

theorem piece_order (hm : 0 < m) (ht : 3 ≤ b-a) (i : BlockPiece m) :
    a ≤ pieceStart a i ∧ pieceStart a i < pieceEnd a b i ∧ pieceEnd a b i ≤ b := by
  rcases i with _ | (_ | j)
  · simp only [pieceStart,pieceEnd]
    exact ⟨le_rfl,by linarith,by linarith⟩
  · simp only [pieceStart,pieceEnd]
    exact ⟨by linarith,by linarith,le_rfl⟩
  exact ⟨(middleTimes_mem hm ht j.isLt.le).1,middleTimes_strict a hm (Nat.lt_succ_self _),
    (middleTimes_mem hm ht (show j.val+1 ≤ m from j.isLt)).2⟩

theorem piece_subset (hm : 0 < m) (ht : 3 ≤ b-a) (i : BlockPiece m) :
    pieceInterior a b i ⊆ Ioo (a:ℝ) (b:ℝ) :=
  Ioo_subset_Ioo (by exact_mod_cast (piece_order hm ht i).1)
    (by exact_mod_cast (piece_order hm ht i).2.2)

theorem piece_before {i j : BlockPiece m} (h : pieceEnd a b i ≤ pieceStart a j) :
    Disjoint (pieceInterior a b i) (pieceInterior a b j) := by
  have he : (pieceEnd a b i:ℝ) ≤ pieceStart a j := by exact_mod_cast h
  exact disjoint_left.mpr fun _ hl hr => hl.2.not_ge (he.trans hr.1.le)

theorem piece_disjoint (a b : ℚ) (hm : 0 < m) :
    Pairwise (Function.onFun Disjoint (pieceInterior (m := m) a b)) := by
  have hl (i : Fin m) : 1+a ≤ middleTimes a m i.val :=
    (middleTimes_zero a m).symm.trans_le ((middleTimes_strict a hm).monotone (Nat.zero_le _))
  have hr (i : Fin m) : middleTimes a m (i.val+1) ≤ 2+a :=
    ((middleTimes_strict a hm).monotone i.isLt).trans_eq (middleTimes_end a hm)
  intro i j hij
  rcases i with _ | (_ | i) <;> rcases j with _ | (_ | j)
  · exact (hij rfl).elim
  · exact piece_before (show 1+a ≤ 2+a by linarith)
  · exact piece_before (hl j)
  · exact Disjoint.symm (piece_before (show 1+a ≤ 2+a by linarith))
  · exact (hij rfl).elim
  · exact Disjoint.symm (piece_before (hr j))
  · exact Disjoint.symm (piece_before (hl i))
  · exact piece_before (hr i)
  exact row_intervals_disjoint (middleTimes_strict a hm) m (show i ≠ j from
    fun h => hij (congrArg (fun k => some (some k)) h))

end FPP3
