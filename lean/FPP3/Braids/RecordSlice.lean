module

public import FPP3.Braids.SpatialModulus
public import FPP3.Braids.RecordContinuity
public import Mathlib.Topology.UniformSpace.Ascoli
public import Mathlib.Topology.MetricSpace.Equicontinuity
public import Mathlib.MeasureTheory.Constructions.BorelSpace.ContinuousMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial slices as random elements of the compact-open function space
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

abbrev BraidPair := BraidSpace × BraidSpace

abbrev BraidSlice := C(BraidPair, ℝ)

noncomputable def recordSlice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t u : ℝ) (ω : WhiteNoiseConfig (Pt 2)) : BraidSlice :=
  ⟨spatialSlice (recordField f σ L M j ω) t u,
    recordField_continuous hf hσ (fun z => (hb z).2) L M j ω
      continuous_const continuous_const continuous_fst continuous_snd⟩

theorem recordSlice_apply (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t u : ℝ) (ω : WhiteNoiseConfig (Pt 2))
    (p : BraidPair) :
    recordSlice hf hσ hb L M j t u ω p = recordField f σ L M j ω t u p.1 p.2 := rfl

theorem recordSlice_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t u : ℝ) :
    Measurable (recordSlice hf hσ hb L M j t u) :=
  ContinuousMap.measurable_iff_eval.mpr fun p =>
    recordField_measurable hf hσ ha hb L M j t u p.1 p.2

end FPP3
