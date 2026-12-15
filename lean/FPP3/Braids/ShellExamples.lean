module

public import FPP3.Braids.FrequentCertificates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The unrefreshed field and a fresh sample
-/

public section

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


theorem shellLocal_id (ν : ProbabilityMeasure RationalField) (t : ℚ) :
    ShellLocal ν t (fun _ => Kernel.id) := by
  intro k
  refine ⟨Measure.id_comp,fun σ j => ⟨Kernel.id,Eventually.of_forall fun X => ?_⟩⟩
  rw [Kernel.id_apply,Kernel.id_apply]
  exact Measure.map_dirac' (shellObservation_measurable _ _ _) X

theorem shellLocal_independent (ν : ProbabilityMeasure RationalField) (t : ℚ) :
    ShellLocal ν t (fun _ => Kernel.const RationalField (ν : Measure RationalField)) := by
  intro k
  refine ⟨?_,fun σ j => ⟨Kernel.const RationalField
    ((ν : Measure RationalField).map (shellObservation t σ j)),Eventually.of_forall fun _ => rfl⟩⟩
  rw [Measure.const_comp,measure_univ,one_smul]

theorem ShellLaw.regular (h : ShellLaw ν ρ C) (hi : RationalIndependent ν)
    (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ Z : ℝ, 1 ≤ Z ∧ ∀ t z (S : Finset ℕ) (n : ℕ), K*(n:ℝ) ≤ S.card →
      (ν : Measure RationalField).real
        {X | δ*(S.card:ℝ) ≤ ((S.filter (fun k => ¬ShellRegular ν ρ C Z t z k X)).card:ℝ)}
        ≤ 2*exp (-M*(n:ℝ)) := by
  obtain ⟨Z,hZ,hh⟩ := h.frequent hi hδ hK hM
  refine ⟨Z,hZ,fun t z S n hs => (measureReal_mono ?_).trans
    (hh t z _ (fun _ => inferInstance) (shellLocal_id ν t) S n hs)⟩
  intro X hx
  simp only [mem_ofPred_eq] at hx ⊢
  refine le_trans hx ?_
  exact_mod_cast Finset.card_le_card (show S.filter (fun k => ¬ShellRegular ν ρ C Z t z k X) ⊆ uncertified ν ρ C Z t z (fun _ => Kernel.id) S X from
    fun k hk => Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hk).1,
      fun hq => (Finset.mem_filter.mp hk).2 hq.1⟩)

end FPP3
