module

public import FPP3.Slow.SlowBoxBounds
public import FPP3.Slow.SlowMomentBounds
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.OriginalMoments
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moments under the original white-noise law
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
variable {M : SlowParameters} {ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}
variable {L : ℕ → ℝ} {c d δ H K : ℝ}

theorem slow_canonical_moments_pair (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ H : ℝ, 0 < H ∧ ∀ᶠ j in atTop, ∀ x y : Pt 2, dist x y ∈ Icc (c*(L j)) (d*(L j)) →
      IsOs μ 1 (δ * slowScale M j (L j))
        (fun ω => |passageTime (convolutionDensity f σ ω) x y - dist x y| - H * slowScale M j (L j)) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (slowAmplitude M j) (slowIndex M) (L j) :=
    profileScale_canonical hμ hrad hf hσ ha hb (slowAmplitude_pos h.1 j) (h.2 j).1
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact slow_moments_pair (by decide : 1 ≤ 2) h hb'
    (fun _ _ => (hb _).2) hn hp hc hd hδ

theorem slow_original_box_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) {R : ℝ} (hR : 0 < R) (hΛ : 0 ≤ Λ) :
    ∃ (N : ℕ) (K : ℝ), 1 ≤ N ∧ 0 < K ∧ ∀ᶠ j in atTop,
      ∀ (s w : ℝ) (x y e : Pt 2) (B B' : Set (Pt 2)),
      s ∈ Icc (c*(L j)) (d*(L j)) → w^2 ≤ Λ*(L j)*slowScale M j (L j) →
      ‖e‖ = 1 → y-x = s • e →
      ChordBox B x e (L j/N) w → ChordBox B' y e (L j/N) w →
      Integrable (fun ν => exp (R * boxError f σ B B' ν / slowScale M j (L j))) μ ∧
        (∫ ν, exp (R * boxError f σ B B' ν / slowScale M j (L j)) ∂μ) ≤ K := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (slowAmplitude M j) (slowIndex M) (L j) :=
    profileScale_canonical hμ hrad hf hσ ha hb (slowAmplitude_pos h.1 j) (h.2 j).1
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  obtain ⟨N,H,hN,_,hh⟩ := slow_box_moments (by decide : 1 ≤ 2) h hb'
    (fun _ _ => (hb _).2) hn hp hc hd (by positivity : 0 < 1/R) hΛ
  refine ⟨N,exp (R * H) * 2,hN,by positivity,?_⟩
  filter_upwards [hh] with j hj
  intro s w x y e B B' hs hw he hxy hB hB'
  exact exponential_allowance hR (slowScale_pos h.1 j (slow_length_pos h j))
    (hj _ _ _ _ _ _ _ hs hw he hxy hB hB')

theorem slow_canonical_point_moments (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) {R : ℝ} (hR : 0 < R) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop, ∀ x y : Pt 2, dist x y ∈ Icc (c*(L j)) (d*(L j)) →
      Integrable (fun ν => exp (R * |passageTime (convolutionDensity f σ ν) x y - dist x y| / slowScale M j (L j))) μ ∧
      (∫ ν, exp (R * |passageTime (convolutionDensity f σ ν) x y - dist x y| / slowScale M j (L j)) ∂μ) ≤ K := by
  obtain ⟨H,_,hh⟩ := slow_canonical_moments_pair hμ hrad hf hσ ha hb hX h hc hd
    (by positivity : 0 < 1/R)
  refine ⟨exp (R * H) * 2,by positivity,?_⟩
  filter_upwards [hh] with j hj
  intro x y hxy
  exact exponential_allowance hR (slowScale_pos h.1 j (slow_length_pos h j)) (hj x y hxy)

end FPP3
