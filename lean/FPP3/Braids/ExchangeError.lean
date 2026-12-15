module

public import FPP3.Braids.MiddleModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding the total error in the sum of the two prices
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

theorem nodePrice_middle (F : Fin m → RationalField) (a : ℚ) (w : RationalTrajectory) :
    nodePrice (middleTimes a m) F (middleNodes w a m) =
      ∑ i : Fin m, middleCost (F i) w a m i.val := rfl

theorem stepPrice_difference (h : CloseTracks a b H δ w w') (ht : 3 ≤ b-a)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε) (hm : 0 < m)
    (hx : RationalModulus V.1 (1+a) (1+a+1) (1/(m:ℝ)) H δ ε)
    (hy : RationalModulus V.2 (1+a) (1+a+1) (1/(m:ℝ)) H δ ε)
    (S : Finset (Fin m)) :
    stepPrice a b S V (w a) (w b) (middleNodes w a m) +
      stepPrice a b S V.swap (w' a) (w' b) (middleNodes w' a m) ≤
    stepPrice a b (∅ : Finset (Fin m)) V (w a) (w b) (middleNodes w a m) +
      stepPrice a b (∅ : Finset (Fin m)) V.swap (w' a) (w' b) (middleNodes w' a m) +
        m*(2*ε) := by
  have he := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => exchange_middle_difference h ht hδ hε hm hx hy S i)
  simp only [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul] at he
  have hh (U : RationalField × RationalField) (i : Fin m) : exchangeFields ∅ U i = U.1 := by
    simp [exchangeFields]
  simp only [stepPrice,nodePrice_middle,hh,Prod.fst_swap]
  linarith only [he]

def MiddleControl (X : RationalField) (τ : ℕ → ℚ) (N m : ℕ) (H δ ε : ℝ) : Prop :=
  ∀ j < N, RationalModulus X (1+τ j) (1+τ j+1) (1/(m:ℝ)) H δ ε

theorem trailCost_difference (hτ : LargeBlocks τ N) (hm : 0 < m)
    (h : CloseTracks (τ 0) (τ N) H δ w w')
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε)
    (hx : MiddleControl V.1 τ N m H δ ε) (hy : MiddleControl V.2 τ N m H δ ε)
    (S : Finset (Fin m)) :
    trailCost τ N S V w + trailCost τ N S V.swap w' ≤
      trailCost τ N (∅ : Finset (Fin m)) V w +
        trailCost τ N (∅ : Finset (Fin m)) V.swap w' + N*(m*(2*ε)) := by
  have he := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin N))) (fun j _ =>
    stepPrice_difference
      (h.restrict (hτ.1.monotone (Nat.zero_le j.val)) (hτ.1.monotone j.isLt))
      (hτ.2 _ j.isLt).1 hδ hε hm (hx j.val j.isLt) (hy j.val j.isLt) S)
  simpa only [trailCost,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,
    Fintype.card_fin,nsmul_eq_mul] using he

theorem trailCost_total (hτ : LargeBlocks τ N) (hm : 0 < m)
    (h : CloseTracks (τ 0) (τ N) H δ w w')
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε)
    (hx : MiddleControl V.1 τ N m H δ ε) (hy : MiddleControl V.2 τ N m H δ ε)
    (ha : ActionLe V.1 w (Icc (τ 0) (τ N)) (τ 0) (τ N) D)
    (hb : ActionLe V.2 w' (Icc (τ 0) (τ N)) (τ 0) (τ N) D) (S : Finset (Fin m)) :
    trailCost τ N S V w + trailCost τ N S V.swap w' ≤ 2*D + N*(m*(2*ε)) :=
  (trailCost_difference hτ hm h hδ hε hx hy S).trans (add_le_add
    ((add_le_add (trailCost_budget hm hτ ha) (trailCost_budget hm hτ (V := V.swap) hb)).trans_eq
      (two_mul _).symm) le_rfl)

end FPP3
