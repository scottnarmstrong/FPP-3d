module

public import FPP3.Braids.OriginLate
public import FPP3.Braids.OriginEarly
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform tightness at the common spatial origin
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {T D : ℝ}

theorem origin_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ j : ℕ, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ |recordField f σ L M j ω t u 0 0| ≤ K} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨K,hK,hh⟩ := origin_late hμ hrad hf hσ ha hb hX h hc hd hδ
  obtain ⟨N,hN⟩ := eventually_atTop.mp hh
  obtain ⟨H,hH⟩ := origin_finite ha hb h hc d N
  refine ⟨max K H,hK.trans_le (le_max_left _ _),?_⟩
  intro j t u htu
  rcases le_or_gt N j with hj|hj
  · refine (measureReal_mono ?_).trans (hN j hj t u htu)
    exact fun _ hω hg => hω (hg.trans (le_max_left _ _))
  have he (ω) := (hH j hj t u htu ω).trans (le_max_right K H)
  simp only [he,not_true_eq_false,Set.ofPred_false,measureReal_empty]
  exact hδ.le

end FPP3
