module

public import FPP3.Scaling.GridAccess
public import FPP3.Braids.MeshCount
public import FPP3.Braids.DyadicCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A probability bound for all finer grids
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {R k l : ℕ} {S : TimePoint → TimePoint → ℝ} {D γ : ℝ} {p q : TimePoint}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]
    {U : Ω → TimePoint → TimePoint → ℝ} {a C : ℝ}

theorem site_pair_card (R k : ℕ) :
    (Fintype.card (ScaleSite R k × ScaleSite R (k+1)) : ℝ) ≤
      (4*((R:ℝ)+6)+1)^6 * ((2:ℝ)^k)^6 := by
  rw [Fintype.card_prod,boxGrid_card,boxGrid_card]
  push_cast
  have hh : (1:ℝ) ≤ 2^k := one_le_pow₀ (by norm_num)
  have he : 0 ≤ ((R:ℝ)+6)*2^k := by positivity
  have h₁ : 2*(((R:ℝ)+6)*2^k)+1 ≤ (4*((R:ℝ)+6)+1)*2^k := by linarith only [hh,he]
  have h₂ : 2*(((R:ℝ)+6)*2^(k+1))+1 ≤ (4*((R:ℝ)+6)+1)*2^k := by
    rw [pow_succ]
    linarith only [hh]
  refine (mul_le_mul (pow_le_pow_left₀ (by positivity) h₁ 3)
    (pow_le_pow_left₀ (by positivity) h₂ 3) (by positivity) (by positivity)).trans_eq ?_
  ring

theorem gridLinks_failure (R : ℕ) (hC : 0 ≤ C)
    (h : ∀ p q, GridJump k p q → P.real {ω | D * (timeMesh k)^γ < U ω p q} ≤ C*(timeMesh k)^12) :
    P.real {ω | ¬ GridLinks (U ω) R k D γ} ≤
      ((4*((R:ℝ)+6)+1)^6 * (2*C)) * timeMesh k := by
  let E (p q : TimePoint) := {ω | GridJump k p q ∧ D * (timeMesh k)^γ < U ω p q}
  have hh (p q) : P.real (E p q) ≤ C*(timeMesh k)^12 := by
    by_cases hj : GridJump k p q
    · exact (measureReal_mono (fun _ hw => hw.2)).trans (h p q hj)
    simp only [E,hj,false_and,Set.ofPred_false,measureReal_empty]
    positivity
  let A (w : ScaleSite R k × ScaleSite R (k+1)) :=
    E (gridNode w.1) (gridNode w.2) ∪ E (gridNode w.2) (gridNode w.1)
  have ha (w) : P.real (A w) ≤ 2*C*(timeMesh k)^12 :=
    (measureReal_union_le _ _).trans ((add_le_add (hh _ _) (hh _ _)).trans_eq (by ring))
  have hs : {ω | ¬ GridLinks (U ω) R k D γ} ⊆ ⋃ w, A w := by
    intro ω hω
    by_contra hb
    apply hω
    intro i j
    have hc : ω ∉ A (i,j) := fun h' => hb (mem_iUnion.mpr ⟨(i,j),h'⟩)
    exact ⟨fun hp => le_of_not_gt fun h' => hc (.inl ⟨hp,h'⟩),
      fun hp => le_of_not_gt fun h' => hc (.inr ⟨hp,h'⟩)⟩
  refine (finite_failure_union hs ha).trans ((mul_le_mul_of_nonneg_right
    (site_pair_card R k) (by positivity)).trans ?_)
  have h₀ := timeMesh_pos k
  have h₁ := timeMesh_le_one k
  have hp : (timeMesh k)^6 ≤ timeMesh k := pow_le_of_le_one h₀.le h₁ (by decide)
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left hp
    (show 0 ≤ (4*((R:ℝ)+6)+1)^6 * (2*C) by positivity))
  unfold timeMesh
  field_simp

theorem gridAccess_failure (R : ℕ) (hC : 0 ≤ C) (hD : 0 < D) (hγ : 0 < γ)
    (ht : ∀ ω, ChordTriangle (U ω))
    (h : ∀ l, k ≤ l → ∀ p q, GridJump l p q →
      P.real {ω | D * (timeMesh l)^γ < U ω p q} ≤ C*(timeMesh l)^12) :
    P.real {ω | ¬ GridAccess (U ω) R k (jumpBudget D γ k)} ≤
      (4*((R:ℝ)+6)+1)^6 * (2*C) * timeMesh k * 2 := by
  let A (n : ℕ) := {ω | ¬ GridLinks (U ω) R (k+n) D γ}
  have hs : {ω | ¬ GridAccess (U ω) R k (jumpBudget D γ k)} ⊆ ⋃ n, A n := by
    intro ω hω
    by_contra hn
    refine hω (grid_access (ht ω) hD hγ (fun l hl => ?_))
    obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hl
    exact of_not_not fun h' => hn (mem_iUnion.mpr ⟨n,h'⟩)
  have hp := timeMesh_pos k
  refine (measureReal_mono hs).trans (geometric_union_bound (by positivity) (fun n => ?_))
  refine (gridLinks_failure R hC (h (k+n) (Nat.le_add_right _ _))).trans_eq ?_
  rw [timeMesh,timeMesh,pow_add,mul_inv,one_div,inv_pow]
  ring

end FPP3
