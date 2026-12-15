module

public import FPP3.Braids.BlockLocalizationTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform block bounds for paths with a bounded start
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

abbrev StartingGrid (B : ℝ) := Grid (⌈B⌉₊+1)

noncomputable def startingLabel (B : ℝ) (g : StartingGrid B) : BraidLabel :=
  fun i => tickValue (g i)

theorem starting_label_exists (hx : ‖x‖ ≤ B) (hk : x ∈ labelCube 1 k₀) :
    ∃ g : StartingGrid B, startingLabel B g = k₀ := by
  refine ⟨fun i => clipTick _ (k₀ i),?_⟩
  ext i
  have hh : |x i-(k₀ i:ℝ)| ≤ 1/2 := by simpa using hk i
  have hu : |x i| ≤ B := (PiLp.norm_apply_le x i).trans hx
  have he : -((↑(⌈B⌉₊+1):ℝ)) ≤ (k₀ i:ℝ) ∧ (k₀ i:ℝ) ≤ ↑(⌈B⌉₊+1) := by
    push_cast
    constructor <;> linarith only [(abs_le.mp hh).1,(abs_le.mp hh).2,(abs_le.mp hu).1,
      (abs_le.mp hu).2,Nat.le_ceil B]
  exact clipTick_value (by exact_mod_cast he)

theorem startingGrid_card (B : ℝ) :
    (Fintype.card (StartingGrid B):ℝ) = (2*(⌈B⌉₊:ℝ)+3)^2 := by
  rw [grid_card]
  push_cast
  ring

def GoodStarts (τ : ℕ → ℚ) (N : ℕ) (H R B ε : ℝ) (X : RationalField) : Prop :=
  ∀ k₀ : BraidLabel, (∃ x, ‖x‖ ≤ H ∧ x ∈ labelCube 1 k₀) → GoodBlocks τ N k₀ R B ε X

theorem good_starts_bound (ν : ProbabilityMeasure RationalField)
    (h : ∀ k₀, (ν : Measure RationalField).real {X | ¬ GoodBlocks τ N k₀ R B ε X} ≤ K)
    (H : ℝ) :
    (ν : Measure RationalField).real {X | ¬ GoodStarts τ N H R B ε X} ≤
      (2*(⌈H⌉₊:ℝ)+3)^2 * K := by
  rw [← startingGrid_card]
  refine finite_failure_union (fun _ hx => ?_) (fun g : StartingGrid H => h (startingLabel H g))
  by_contra hf
  apply hx
  rintro k₀ ⟨x,hx,hk⟩
  obtain ⟨g,rfl⟩ := starting_label_exists hx hk
  exact of_not_not fun h' => hf (mem_iUnion.mpr ⟨g,h'⟩)

theorem uniform_good_starts (hρ : 0 < ρ) (hr : ρ ≤ 1) (hε : 0 < ε) :
    ∃ R B : ℝ, 0 ≤ R ∧ 0 < B ∧
      ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ (τ : ℕ → ℚ) (N : ℕ), TimedBlocks τ N → ∀ H : ℝ,
      (ν : Measure RationalField).real {X | ¬ GoodStarts τ N H R B ε X} ≤
        (2*(⌈H⌉₊:ℝ)+3)^2 * (2*exp (-(N:ℝ))) := by
  obtain ⟨M,hM,h⟩ := uniform_cell_moment hρ hr zero_lt_one
    (by norm_num : (0:ℝ)<4) zero_lt_one zero_le_one
  have hm := zero_le_one.trans hM
  have he := half_pos hε
  obtain ⟨K,hK,hh⟩ := block_envelope_tail hρ hr (exp_pos (-testCost (listCost M) (ε/2)))
  have hb := div_pos (listCost_pos hm) he
  refine ⟨_,_,confinementRadius_nonneg (by norm_num : (0:ℝ)≤4) hK zero_le_one (listCost M/(ε/2)),hb,?_⟩
  intro ν hν τ N hτ H
  have hf := good_blocks_tail hν hm h hτ he hK (hh ν hν)
  rw [add_halves] at hf
  exact good_starts_bound ν hf H

end FPP3
