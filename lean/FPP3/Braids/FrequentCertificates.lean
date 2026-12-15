module

public import FPP3.Braids.ShellRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential frequency of simultaneous renewal certificates
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {Q : Bool → ℕ → ℕ → RationalField → ℝ}
variable {κ : ℕ → Kernel RationalField RationalField}


open scoped Classical

noncomputable def uncertified (ν : ProbabilityMeasure RationalField) (ρ C Z : ℝ)
    (t : ℚ) (z : BraidSpace) (κ : ℕ → Kernel RationalField RationalField)
    (S : Finset ℕ) (X : RationalField) : Finset ℕ :=
  S.filter (fun k => ¬ShellCertified ν ρ C Z t z κ k X)

theorem ShellLaw.frequent (h : ShellLaw ν ρ C) (hi : RationalIndependent ν)
    (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ t z (κ : ℕ → Kernel RationalField RationalField), (∀ k, IsMarkovKernel (κ k)) → ShellLocal ν t κ →
      ∀ (S : Finset ℕ) (n : ℕ), K*(n:ℝ) ≤ S.card →
      (ν : Measure RationalField).real
        {X | δ*(S.card:ℝ) ≤ ((uncertified ν ρ C Z t z κ S X).card:ℝ)}
        ≤ 2*exp (-M*(n:ℝ)) := by
  obtain ⟨Z,hZ,hh⟩ := h.trial_rate hi (half_pos hδ) hK hM
  refine ⟨Z,hZ,fun t z κ hm hκ S n hs => ?_⟩
  obtain ⟨Q,hq,he⟩ := hκ.test ρ C Z z
  let F := failedTrials ν ρ C Z t z Q S
  let U (σ : Bool) := {X | δ/2*(S.card:ℝ) ≤ ((F X σ).card:ℝ)}
  have hb (σ : Bool) : (ν : Measure RationalField).real (U σ) ≤ exp (-M*(n:ℝ)) :=
    hh t z Q hq S n hs σ
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
    ((measureReal_union_le (U true) (U false)).trans
      ((add_le_add (hb true) (hb false)).trans_eq (two_mul _).symm))
  filter_upwards [he] with X hx
  intro hv
  change δ*(S.card:ℝ) ≤ ((uncertified ν ρ C Z t z κ S X).card:ℝ) at hv
  have hsub : uncertified ν ρ C Z t z κ S X ⊆ F X true ∪ F X false := by
    intro k hk
    obtain ⟨hks,hu⟩ := Finset.mem_filter.mp hk
    by_contra hb
    exact hu (shell_certified hks (by
      intro σ
      cases σ
      · exact fun hz => hb (Finset.mem_union.mpr (Or.inr hz))
      exact fun hz => hb (Finset.mem_union.mpr (Or.inl hz))) hx)
  have hc := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
  have hc' : δ*(S.card:ℝ) ≤ ((F X true).card:ℝ) + ((F X false).card:ℝ) :=
    hv.trans (by exact_mod_cast hc)
  by_contra hu
  have ht : ((F X true).card:ℝ) < δ/2*(S.card:ℝ) := lt_of_not_ge fun hz => hu (Or.inl hz)
  have hf : ((F X false).card:ℝ) < δ/2*(S.card:ℝ) := lt_of_not_ge fun hz => hu (Or.inr hz)
  linarith only [ht,hf,hc']

end FPP3
