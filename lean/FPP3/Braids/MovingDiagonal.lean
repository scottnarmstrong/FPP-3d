module

public import FPP3.Braids.IndependentTubes
public import FPP3.Braids.ApproximateIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Diagonal approximation with arbitrary late-index constraints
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
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem moving_diagonal {E : Type*} [TopologicalSpace E] [PseudoMetrizableSpace E]
    {Y : ℕ → ℕ → E} {Z : ℕ → E} {z : E} {p : ℕ → Prop}
    (hy : ∀ n, Tendsto (Y n) atTop (𝓝 (Z n))) (hz : Tendsto Z atTop (𝓝 z))
    (hp : ∀ᶠ j in atTop, p j) :
    ∃ β : ℕ → ℕ, Tendsto β atTop atTop ∧ (∀ n, p (β n)) ∧
      Tendsto (fun n => Y n (β n)) atTop (𝓝 z) := by
  let : PseudoMetricSpace E := pseudoMetrizableSpacePseudoMetric E
  have hh (n : ℕ) := ((eventually_ge_atTop n).and (hp.and
    (Metric.tendsto_nhds.mp (hy n) (1 / ((n:ℝ)+1)) (by positivity)))).exists
  choose β hβ using hh
  refine ⟨β,tendsto_atTop_mono (fun n => (hβ n).1) tendsto_id,
    fun n => (hβ n).2.1,Metric.tendsto_nhds.mpr ?_⟩
  intro ε hε
  filter_upwards [Metric.tendsto_nhds.mp hz (ε/2) (half_pos hε),
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos hε))]
    with n hn hn'
  exact lt_of_le_of_lt (dist_triangle _ (Z n) _)
    ((add_lt_add ((hβ n).2.2.trans hn') hn).trans_eq (add_halves ε))

end FPP3
