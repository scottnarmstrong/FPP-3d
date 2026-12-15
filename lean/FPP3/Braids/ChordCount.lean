module

public import FPP3.Braids.AdjacentChords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial counting of single and adjacent chord codes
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
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

noncomputable def codeScale (D : ℝ) : ℕ := ⌈2*D⌉₊

theorem codeScale_bounds (hD : 0 < D) : 1 ≤ codeScale D ∧ 2/(codeScale D:ℝ) ≤ 1/D := by
  have he : 2*D ≤ (codeScale D:ℝ) := Nat.le_ceil _
  have hp := (show 0 < 2*D by positivity).trans_le he
  refine ⟨by exact_mod_cast hp,?_⟩
  rw [div_le_div_iff₀ hp hD,one_mul]
  exact he

noncomputable def chordCount (B : ℝ) (k : ℕ) : ℝ :=
  ((k:ℝ)+1)^2 * ((4*(⌈B⌉₊:ℝ)+1)^4 * (k:ℝ)^8)

theorem chordCount_nonneg (B : ℝ) (k : ℕ) : 0 ≤ chordCount B k := by
  unfold chordCount
  positivity

theorem chord_count (B : ℝ) (hk : 1 ≤ k) :
    (Fintype.card (ChordCode B k):ℝ) ≤ chordCount B k := by
  rw [Fintype.card_prod,Fintype.card_prod,Fintype.card_fin,Nat.cast_mul,Nat.cast_mul,
    Nat.cast_add,Nat.cast_one,← pow_two]
  exact mul_le_mul_of_nonneg_left (mesh_pair_count _ hk) (by positivity)

theorem adjacent_count (B : ℝ) (hk : 1 ≤ k) :
    (Fintype.card (ChordCode B k × ChordCode B k):ℝ) ≤ chordCount B k ^2 := by
  rw [Fintype.card_prod,Nat.cast_mul,← pow_two]
  exact pow_le_pow_left₀ (by positivity) (chord_count B hk) _

noncomputable def chordCharge (B D : ℝ) : ℝ :=
  2 * (chordCount B (codeScale D) + chordCount B (codeScale D)^2)

theorem chordCharge_nonneg (B D : ℝ) : 0 ≤ chordCharge B D := by
  have he := chordCount_nonneg B (codeScale D)
  unfold chordCharge
  positivity

theorem powerBound_chordCharge (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => chordCharge (f t) (g t)) := by
  have h₄ := powerBound_const (by norm_num : (0:ℝ) ≤ 4)
  have hk := (powerBound_two.mul hg).ceil
  have hh := ((hk.add powerBound_one).pow 2).mul
    ((((h₄.mul hf.ceil).add powerBound_one).pow 4).mul (hk.pow 8))
  exact powerBound_two.mul (hh.add (hh.pow 2))

end FPP3
