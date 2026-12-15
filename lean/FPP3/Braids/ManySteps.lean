module

public import FPP3.Braids.BlockBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Combining sparse sets of bad blocks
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
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {k₀ k₁ k₂ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ}
variable {D₀ : Fin N → ℝ} {p₀ : ℚ → ℝ}

def ManySteps (ε : ℝ) (P : Fin N → Prop) : Prop :=
  ∀ J : Finset (Fin N), (∀ j ∈ J, ¬ P j) → (J.card:ℝ) ≤ ε*N

variable {P₁ P₂ : Fin N → Prop}

theorem ManySteps.mono (h : ManySteps ε P₁) (hp : ∀ j, P₁ j → P₂ j) :
    ManySteps ε P₂ :=
  fun J hJ => h J fun j hj hh => hJ j hj (hp j hh)

theorem ManySteps.and (h : ManySteps ε P₁) (h' : ManySteps δ P₂) :
    ManySteps (ε+δ) (fun j => P₁ j ∧ P₂ j) := by
  classical
  intro J hJ
  have he := h (J.filter (fun j => ¬ P₁ j)) fun _ hj => (Finset.mem_filter.mp hj).2
  have hh := h' (J.filter P₁) fun j hj hf =>
    hJ j (Finset.mem_filter.mp hj).1 ⟨(Finset.mem_filter.mp hj).2,hf⟩
  have hc : ((J.filter P₁).card:ℝ)+((J.filter (fun j => ¬ P₁ j)).card:ℝ) = J.card :=
    by exact_mod_cast J.card_filter_add_card_filter_not P₁
  linarith only [he,hh,hc]

theorem ManySteps.witness (h : ManySteps ε P₁) :
    ∃ J : Finset (Fin N), (1-ε)*N ≤ (J.card:ℝ) ∧ ∀ j ∈ J, P₁ j := by
  classical
  let J := Finset.univ.filter P₁
  have he := h (Finset.univ.filter (fun j => ¬ P₁ j)) fun _ hj => (Finset.mem_filter.mp hj).2
  have hh := Finset.univ.card_filter_add_card_filter_not P₁
  rw [Finset.card_univ,Fintype.card_fin] at hh
  have hc : (J.card:ℝ)+((Finset.univ.filter (fun j => ¬ P₁ j)).card:ℝ) = N :=
    by exact_mod_cast hh
  exact ⟨J,by linarith only [he,hc],fun _ hj => (Finset.mem_filter.mp hj).2⟩

theorem many_small_values {f : Fin N → ℝ} (hf : ∀ j, 0 ≤ f j)
    (h : ∑ j, f j ≤ C*N) (hC : 0 < C) (hε : 0 < ε) :
    ManySteps ε (fun j => f j ≤ C/ε) := by
  intro J hJ
  have he := Finset.sum_le_sum (s := J)
    (fun j hj => le_of_lt (lt_of_not_ge (hJ j hj)))
  rw [Finset.sum_const,nsmul_eq_mul] at he
  have hh := he.trans ((Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J)
    (fun j _ _ => hf j)).trans h)
  refine le_of_mul_le_mul_right ?_ (div_pos hC hε)
  exact hh.trans_eq (by field_simp)

def CheapBlock (τ : ℕ → ℚ) (w : RationalTrajectory) (D : Fin N → ℝ) (K : ℝ) (j : Fin N) : Prop :=
  blockKinetic τ w j ≤ K ∧ |D j| ≤ K

theorem cheap_blocks (hτ : TimedBlocks τ N) (hM : 0 ≤ M)
    (hc : BlockControl hτ.1 N k₀ M X)
    (h : PathLabels τ w k₀ ℓ) (hp : BlockActions X τ w D₀) (hε : 0 < ε) :
    ManySteps ε (CheapBlock τ w D₀ (listCost M/ε)) := by
  have hh := (block_action_sum hτ hM hc h hp).2
  refine (many_small_values (fun j => add_nonneg (hτ.kinetic_nonneg w j) (abs_nonneg _))
    hh (listCost_pos hM) hε).mono ?_
  exact fun j hj => ⟨(le_add_of_nonneg_right (abs_nonneg _)).trans hj,
    (le_add_of_nonneg_left (hτ.kinetic_nonneg w j)).trans hj⟩

end FPP3
