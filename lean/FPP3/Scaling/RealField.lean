module

public import FPP3.Slow.SlowRational
public import FPP3.Braids.ContinuumAssociation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The space of continuous fields with real time coordinates
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

/-- The order on the two time coordinates is strict. The topology on
continuous fields is therefore uniform convergence on compact sets
away from the time diagonal. -/
abbrev TimePoint := ℝ × BraidSpace
abbrev RealChord := {z : TimePoint × TimePoint // z.1.1 < z.2.1}
abbrev RealField := C(RealChord,ℝ)

theorem chord_locally_compact : LocallyCompactSpace RealChord :=
  by
    have ho : IsOpen {z : TimePoint × TimePoint | z.1.1 < z.2.1} :=
      isOpen_lt continuous_fst.fst continuous_snd.fst
    exact ho.locallyCompactSpace

attribute [local instance] chord_locally_compact

theorem field_second_countable : SecondCountableTopology RealField := inferInstance
theorem field_borel : BorelSpace RealField := inferInstance
theorem field_metrizable : PseudoMetrizableSpace RealField := inferInstance

attribute [local instance] field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def rationalChord (i : RationalStep) (z : BraidPair) : RealChord :=
  ⟨((stepStart i,z.1),(stepEnd i,z.2)),step_order i⟩

theorem rationalChord_continuous (i : RationalStep) : Continuous (rationalChord i) :=
  ((continuous_const.prodMk continuous_fst).prodMk
    (continuous_const.prodMk continuous_snd)).subtype_mk _

noncomputable def restrictTimes (D : RealField) : RationalField :=
  fun i => D.comp ⟨rationalChord i,rationalChord_continuous i⟩

theorem restrictTimes_continuous : Continuous restrictTimes :=
  continuous_pi fun i =>
    ContinuousMap.continuous_precomp ⟨rationalChord i,rationalChord_continuous i⟩

noncomputable def realSlowField (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters)
    (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : RealField :=
  ⟨fun z => slowField f σ L M j ω z.val.1.1 z.val.2.1 z.val.1.2 z.val.2.2,
    slowField_continuous hf hσ (fun z => (hb z).2) L M j ω
      continuous_subtype_val.fst.fst continuous_subtype_val.snd.fst
      continuous_subtype_val.fst.snd continuous_subtype_val.snd.snd⟩

theorem realSlowField_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters)
    (j : ℕ) : Measurable (realSlowField hf hσ hb L M j) :=
  ContinuousMap.measurable_iff_eval.mpr fun z =>
    slowField_measurable hf hσ ha hb L M j z.val.1.1 z.val.2.1 z.val.1.2 z.val.2.2

theorem restrictTimes_slow (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) :
    restrictTimes ∘ realSlowField hf hσ hb L M j = slowRational hf hσ hb L M j :=
  rfl

end FPP3
