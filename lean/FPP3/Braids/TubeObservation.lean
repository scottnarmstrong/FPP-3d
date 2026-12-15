module

public import FPP3.Braids.ShiftedTube
public import FPP3.Braids.RationalObservations
public import FPP3.Braids.AffineInvariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every translated observation has a version using noise in its own tube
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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

noncomputable def tubeObservation (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (H : ℝ) (v : BraidSpace)
    (ω : WhiteNoiseConfig (Pt 2)) (z : RationalSite) : ℝ :=
  ((regional_passage_proxy hf hσ ha hb (transverseTube (recordWidth M j (L j)) H v)
      (recordPoint L M j (stepStart z.1) (z.2.1+v)) (recordPoint L M j (stepEnd z.1) (z.2.2+v))).choose ω -
    (stepEnd z.1 - stepStart z.1) * L j) / recordScale M j (L j)

theorem tubeObservation_regional (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (H : ℝ) (v : BraidSpace) :
    Measurable[regionInfo (transverseTube (recordWidth M j (L j)) H v)] (tubeObservation hf hσ ha hb L M j H v) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo (transverseTube (recordWidth M j (L j)) H v)
  apply Measurable.of_eval
  intro z
  exact (((regional_passage_proxy hf hσ ha hb (transverseTube (recordWidth M j (L j)) H v)
      (recordPoint L M j (stepStart z.1) (z.2.1+v)) (recordPoint L M j (stepEnd z.1) (z.2.2+v))).choose_spec.1.sub measurable_const).div_const _)

end FPP3
