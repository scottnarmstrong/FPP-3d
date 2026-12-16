module

public import FPP3.Directed.FrameBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Two-sided estimates on the transverse scale of near minimizers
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

open IsotropicVariance.Paper.Proofs.Bridge

variable {x e : Pt 2} {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {A C δ s n : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}

/-- The tube tail covers every site on all trips within a fixed multiple
of the fluctuation scale of the optimum. For each prescribed interior cut
there is also a positive chance that a whole cylinder is excluded from
every sufficiently close approximation. The two probability events may
depend on the endpoints, and the second may also depend on the cut. -/
theorem transverse_fluctuations (hW : IsWhiteNoise W P)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    {τ : ℝ} (hτ : τ ∈ Ioc (0:ℝ) (1/2)) (hδ : 0 < δ) :
    ∃ d C N : ℝ, 0 < d ∧ 0 < C ∧ 0 < N ∧
      ∀ n : ℝ, N ≤ n → ∀ x e : Pt 2, ‖e‖ = 1 →
      let y := x + n • e
      let T := fun ω => passageTime (convolutionDensity f σ (W ω))
      let A := √(variance (fun ω => T ω x y) P)
      0 < A ∧
        (∀ H : ℝ, 0 ≤ H → ∃ E, MeasurableSet E ∧
          P E ≤ ENNReal.ofReal (2*exp (-(H^2/C))) ∧
          ∀ ω ∉ E, ∀ z : Pt 2, T ω x z + T ω z y ≤ T ω x y + δ*A →
            ‖z-x-⟪z-x,e⟫ • e‖ ≤ H*√(n*A)) ∧
        (∀ s ∈ Icc τ (1-τ), ∃ E, MeasurableSet E ∧ ENNReal.ofReal d ≤ P E ∧
          ∀ ω ∈ E, ∀ z : Pt 2,
            |⟪z-x,e⟫ - s*n| ≤ d*n → ‖z-x-⟪z-x,e⟫ • e‖ ≤ d*√(n*A) →
            T ω x y + d*A < T ω x z + T ω z y) := by
  have hμ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨d,hd,hl⟩ := canonical_axis_gap hμ hf₀ hrad hf hI hσ ha hb hder hsign hτ
  obtain ⟨C,hC,hu⟩ := canonical_axis_tubes hμ hf₀ hrad hf hI hσ ha hb hder hsign hδ
  obtain ⟨N,hN⟩ := eventually_atTop.mp (hl.and (hu.and (eventually_gt_atTop 0)))
  refine ⟨d,C,N,hd,hC,(hN N le_rfl).2.2,?_⟩
  intro n hn x e he
  obtain ⟨⟨hA,hgap⟩,⟨_,ht⟩,hn'⟩ := hN n hn
  obtain ⟨g,hg⟩ := trip_frame x he
  dsimp only
  rw [frame_amplitude hW hrad hf hσ.continuous ha hb hn'.le x he]
  exact ⟨hA,hg.upper hW hrad (ht.gaussian hn' hA hC),
    fun s hs => hg.avoid hW hrad (hgap s hs)⟩

end FPP3
