module

public import FPP3.Braids.MeshFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The short-step correction vanishes in probability on each bounded window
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
variable {C : ℝ}
variable {R k : ℕ}

theorem record_short_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (B : ℝ) (hε : 0 < ε) (hδ : 0 < δ) :
    ∀ᶠ k in atTop, ∀ᶠ j in atTop, ∀ (t u : ℝ), u-t ∈ Icc (meshTime k) (2*meshTime k) →
      μ.real {ω | ¬ HasWindowBound (recordField f σ L M j ω) t u B ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := cell_failure hμ hrad hf hσ ha hb hX h hε
  obtain ⟨R,hR⟩ := exists_nat_ge B
  filter_upwards [mesh_tail R hC hε hδ,eventually_ge_atTop 1] with k hk hk'
  obtain ⟨H,hH⟩ := windowPoint_bound R k
  filter_upwards [hh k hk' H] with j hj
  intro t u htu
  refine (mesh_failure (D := recordField f σ L M j) hk' hR ?_).trans hk
  exact fun i l => hj t u htu _ _ (hH i) (hH l)

end FPP3
