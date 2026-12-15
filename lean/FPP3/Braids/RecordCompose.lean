module

public import FPP3.Braids.DirectedCompose
public import FPP3.Braids.CriticalEuclidean
public import FPP3.Prism.Selection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact composition and configuration measurability of the record field
-/

public section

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

theorem record_compose (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords μ (axialError f σ) M L) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) :
    CostComposes (recordField f σ L M j ω) := by
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hl := critical_length_pos h j
  exact directed_compose hm ha (fun _ => hb _) hl
    (recordScale_pos h.1 j hl) (recordWidth_pos h.1 j hl)

theorem record_exact_iff (h : CriticalRecords μ (axialError f σ) M L) {ω : WhiteNoiseConfig (Pt 2)} :
    recordField f σ L M j ω t u x y =
      recordField f σ L M j ω t s x z + recordField f σ L M j ω s u z y ↔
      passageTime (convolutionDensity f σ ω) (recordPoint L M j t x) (recordPoint L M j u y) =
      passageTime (convolutionDensity f σ ω) (recordPoint L M j t x) (recordPoint L M j s z) +
      passageTime (convolutionDensity f σ ω) (recordPoint L M j s z) (recordPoint L M j u y) :=
  directed_exact_iff (recordScale_pos h.1 j (critical_length_pos h j))

theorem recordField_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t u : ℝ) (x y : BraidSpace) :
    Measurable fun ω => recordField f σ L M j ω t u x y :=
  ((configuration_passage_measurable hf hσ ha hb (recordPoint L M j t x)
    (recordPoint L M j u y)).sub measurable_const).div_const _

theorem recordMetricError_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t u : ℝ) (x y : BraidSpace) :
    Measurable fun ω => recordMetricError f σ L M j ω t u x y :=
  ((configuration_passage_measurable hf hσ ha hb (recordPoint L M j t x)
    (recordPoint L M j u y)).sub measurable_const).div_const _

end FPP3
