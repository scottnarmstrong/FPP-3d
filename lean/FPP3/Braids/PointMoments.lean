module

public import FPP3.Braids.ExponentialAllowance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All fixed exponential moments of the original point costs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {M ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}
variable {L : ℕ → ℝ} {c d δ H K : ℝ}

theorem canonical_point_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) {R : ℝ} (hR : 0 < R) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop, ∀ x y : Pt 2, dist x y ∈ Icc (c*(L j)) (d*(L j)) →
      Integrable (fun ν => exp (R * |passageTime (convolutionDensity f σ ν) x y - dist x y| / recordScale M j (L j))) μ ∧
      (∫ ν, exp (R * |passageTime (convolutionDensity f σ ν) x y - dist x y| / recordScale M j (L j)) ∂μ) ≤ K := by
  obtain ⟨H,_,hh⟩ := canonical_moments_pair hμ hrad hf hσ ha hb hX h hc hd
    (by positivity : 0 < 1/R)
  refine ⟨exp (R * H) * 2,by positivity,?_⟩
  filter_upwards [hh] with j hj
  intro x y hxy
  exact exponential_allowance hR (recordScale_pos h.1 j (critical_length_pos h j)) (hj x y hxy)

end FPP3
