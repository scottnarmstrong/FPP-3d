module

public import FPP3.Braids.UniformModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform spatial equicontinuity in probability for every fixed time pair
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
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

def spatialSlice (D : BraidCost) (t u : ℝ) (p : BraidSpace × BraidSpace) : ℝ :=
  D t u p.1 p.2

def HasSpatialModulus (F : BraidSpace × BraidSpace → ℝ) (B η ε : ℝ) : Prop :=
  ∀ p q, ‖p‖ ≤ B → ‖q‖ ≤ B → dist p q ≤ η → |F p - F q| ≤ ε

theorem spatial_modulus_of_endpoint {D : BraidCost}
    (h : HasEndpointModulus D t u t u B η ε) :
    HasSpatialModulus (spatialSlice D t u) B η ε := by
  intro p q hp hq hpq
  rw [Prod.norm_def,max_le_iff] at hp hq
  rw [Prod.dist_eq,max_le_iff] at hpq
  exact h _ _ _ _ hp.1 hp.2 hq.1 hq.2 hpq.1 hpq.2

theorem record_spatial_modulus (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ j : ℕ, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ HasSpatialModulus (spatialSlice (recordField f σ L M j ω) t u) B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨η,hη,hh⟩ := record_uniform_modulus hμ hrad hf hσ ha hb hX h hc hd hB hε hδ
  refine ⟨η,hη,?_⟩
  intro j t u htu
  have he (v : ℝ) : |v-v| ≤ η := by rw [sub_self,abs_zero]; exact hη.le
  refine (measureReal_mono ?_).trans (hh j t u t u htu htu (he t) (he u))
  exact fun _ hω hg => hω (spatial_modulus_of_endpoint hg)

end FPP3
