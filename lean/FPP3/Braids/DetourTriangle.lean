module

public import FPP3.Braids.PieceEvaluation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A discounted detour forces a low point-to-point price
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

def endpointDiscount (a b : ℚ) (H D : ℝ) : Set RationalField :=
  {X | ∃ x y, ‖x‖ ≤ H ∧ ‖y‖ ≤ H ∧ rationalCost X a b x y < D}

theorem endpointDiscount_open (hab : a < b) (H D : ℝ) : IsOpen (endpointDiscount a b H D) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro X ⟨x,y,hx,hy,h⟩
  exact ⟨{X | rationalCost X a b x y < D},fun _ hh => ⟨x,y,hx,hy,hh⟩,
    isOpen_lt (rationalCost_continuous hab x y) continuous_const,h⟩

theorem nodePrice_triangle (hX : RationalComposes X) (hm : 0 < m)
    (a : ℚ) (w : ℕ → BraidSpace) :
    rationalCost X (1+a) (2+a) (w 0) (w m) ≤
      nodePrice (middleTimes a m) (fun _ : Fin m => X) w := by
  have he := route_triangle hX (middleTimes_strict a hm) w m
  rw [middleTimes_zero,middleTimes_end a hm,← Fin.sum_univ_eq_sum_range] at he
  exact he

theorem stepPrice_triangle (hX : RationalComposes X) (ht : 3 ≤ b-a) (hm : 0 < m)
    (x y : BraidSpace) (w : ℕ → BraidSpace) :
    rationalCost X a b x y ≤ stepPrice a b (∅ : Finset (Fin m)) (X,X) x y w := by
  have he : exchangeFields (∅ : Finset (Fin m)) (X,X) = fun _ => X := by
    funext j
    simp [exchangeFields]
  rw [stepPrice,he]
  refine (rationalCost_three hX (d := a) (e := b) (i₁ := 1+a) (i₂ := 2+a)
    (by linarith) (by linarith) (by linarith) x y (w 0) (w m)).trans ?_
  exact add_le_add (add_le_add le_rfl (nodePrice_triangle hX hm a w)) le_rfl

theorem piecePrice_triangle (hX : RationalComposes X) (hm : 0 < m) (hτ : LargeBlocks τ N)
    (w : RationalTrajectory) (v : Fin N → ℕ → BraidSpace) :
    rationalCost X (τ 0) (τ N) (w (τ 0)) (w (τ N)) ≤ piecePrice τ (pieceRows τ N m X) w v := by
  have hh : commonRows τ N (∅ : Finset (Fin m)) (X,X) = pieceRows τ N m X := by
    funext i
    simp [commonRows,resample]
  rw [← hh,piecePrice_commonRows]
  refine (route_triangle hX hτ.1 (fun j => w (τ j)) N).trans ?_
  rw [← Fin.sum_univ_eq_sum_range]
  exact Finset.sum_le_sum fun i _ =>
    stepPrice_triangle hX (hτ.2 i.val i.isLt).1 hm _ _ _

theorem discountedPieces_discount (hX : RationalComposes X) (hm : 0 < m) (hτ : LargeBlocks τ N)
    (h : pieceRows τ N m X ∈ discountedPieces τ N m H D) :
    X ∈ endpointDiscount (τ 0) (τ N) H D := by
  obtain ⟨w,v,h₀,h₁,hv⟩ := h
  exact ⟨_,_,h₀,h₁,(piecePrice_triangle hX hm hτ w v).trans_lt hv⟩

end FPP3
