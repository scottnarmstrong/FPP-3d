module

public import FPP3.Braids.PairError
public import FPP3.Braids.PowerModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Close pairs at a prescribed change of units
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


noncomputable def pairMesh (C α t : ℝ) : ℝ := ((1/√C)*t^3)*t^α

theorem indexed_resolution (hu : 0 < u) (hC : 0 < C) (hW : √C*(u:ℝ) ≤ W)
    (hδ : 0 ≤ δ) (hm : δ*pairMesh C α (exchangeIndex u) ≤ 1) :
    δ/W ≤ 1/(exchangeIndex u)^α := by
  have ht := exchangeIndex_pos hu
  rw [le_div_iff₀ (by positivity)]
  have he := indexed_positions hu hC hW zero_le_one
  refine le_trans (b := δ*pairMesh C α (exchangeIndex u)) ?_ hm
  unfold pairMesh
  rw [← mul_assoc,div_eq_mul_one_div δ]
  gcongr

theorem indexed_threshold (k : ℕ) (D : ℝ) (hs : 0 < s) (hC : 0 < C) :
    ∀ᶠ t : ℝ in atTop, 12 ≤ s*t^3 ∧ 16*D ≤ gainFraction k*(s*C/4)*t := by
  have hg := gainFraction_pos k
  filter_upwards [eventually_ge_atTop (1:ℝ),eventually_ge_atTop (12/s),
    eventually_ge_atTop (16*D/(gainFraction k*(s*C/4)))] with t ht ht' hd
  rw [div_le_iff₀' (by positivity)] at hd
  rw [div_le_iff₀' hs] at ht'
  have ht'' : t ≤ t^3 := by
    simpa using pow_le_pow_right₀ ht (show 1 ≤ (3:ℕ) by decide)
  exact ⟨ht'.trans (mul_le_mul_of_nonneg_left ht'' hs.le),hd⟩

theorem indexed_pair (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (hB : 0 ≤ B) (D : ℝ) (hC : 0 < C) :
    ∃ α : ℝ, 0 ≤ α ∧ ∀ M : ℝ, 0 ≤ M → ∀ᶠ t : ℝ in atTop,
    ∀ (ν : ProbabilityMeasure RationalField), RecordLaw ν ρ →
    ∀ (u : ℚ) (hu : 0 < u) (W Q δ : ℝ), exchangeIndex u = t →
      (u:ℝ) ≤ 1 → 0 < W → 0 < Q → C*(u:ℝ)^((2:ℝ)/3) ≤ Q →
      W^2 = (u:ℝ)*Q → RecordLaw (stretchLaw ν hu W Q) (ρ/2) →
      0 ≤ δ → δ*pairMesh C α t ≤ 1 →
      (fieldPairLaw ν).real (closePair a b B D δ) ≤ 1/t^M := by
  have hs : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have hc : 0 < ρ/2 := by positivity
  have hd : ρ/2 ≤ 1/3 := by linarith
  obtain ⟨k,ε,hk,he,hk'⟩ := uniform_pair_comparison hc hd
  have hp := (powerBound_const (show 0 ≤ B/√C by positivity)).mul (powerBound_id.pow 3)
  obtain ⟨α,hα,hmod⟩ := power_modulus hc (by linarith) he
    (show (0:ℝ) < k by positivity) hp
  obtain ⟨K,hK,hcell⟩ := uniform_cell_moment hρ (by linarith) hs hs zero_lt_one hB
  refine ⟨α,hα,?_⟩
  intro M hM
  have herr := pairError_decay k hs (show 0 ≤ B/√C by positivity)
    (zero_le_one.trans hK) (show 0 < ((b:ℝ)-a)*C/4 by positivity) hM
  filter_upwards [hmod,herr,indexed_threshold k D hs hC] with t hm ht h
  intro ν hν u hu W Q δ heq hu' hW hQ hq hw hν' hδ hm'
  subst t
  obtain ⟨N,hN,hn,hN',hτ⟩ := outer_grid hu h.1
  have charge := indexed_charge hu hs hC hq hn
  have width := indexed_width hu hu' hC hq hW hw
  have hpos := indexed_positions hu hC width hB
  have hres := indexed_resolution hu hC width hδ hm'
  have hK' := hcell ν (hν.scaled hr) (rationalStep a b hab) ⟨le_rfl,le_rfl⟩
  exact (hk'.on_grid hu hW hQ hab hν' hK' hτ hN hδ (indexed_budget k charge h.2)
    (fun o => hm _ (hν'.scaled hd) o _ _ hpos hres)).trans
      (ht N _ _ hpos hn hN' charge)

end FPP3
