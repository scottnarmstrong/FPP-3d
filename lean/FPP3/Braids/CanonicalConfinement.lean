module

public import FPP3.Braids.CanonicalTube
public import FPP3.Braids.TubeTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform confinement with Gaussian tails in the continuum model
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
open IsotropicVariance.Paper.Proofs.Profiles

theorem canonical_confinement (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hd : 0 < d) (hK : 0 < K) :
    ∃ C : ℝ, 0 < C ∧ ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (B B' : Set (Pt 2)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * recordWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * recordWidth M j n) →
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ u ∈ B, ∃ v ∈ B', ∃ z,
          passageTime (convolutionDensity f σ ω) u z + passageTime (convolutionDensity f σ ω) z v ≤
            passageTime (convolutionDensity f σ ω) u v + 1 ∧ H * recordWidth M j n ≤ ‖Pt.tr (g.symm z)‖} ≤
          ENNReal.ofReal (2 * exp (-(H^2/C))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := canonical_tubes hμ hrad hf hσ ha hb hX h hd hK
  refine ⟨C,hC,?_⟩
  intro c hc
  filter_upwards [hh c hc] with j hj
  intro n r g B B' hn hr hr' hB hB' hu hv H hH
  obtain ⟨U,hU,_,hs⟩ := hj n r g B B' hn hr hr' hB hB' hu hv
  have hn₀ := (mul_pos hc (critical_length_pos h j)).trans_le hn.1
  refine tube_tail hC h.1 hn₀ hH hU ?_
  rintro ω ⟨u,hu',v,hv',z,hz,hz'⟩
  exact ⟨_,hz',hs ω u hu' v hv' z hz⟩

end FPP3
