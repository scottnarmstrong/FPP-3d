module

public import FPP3.Orbit.TwoTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The same finite list of sites works for every limit of a model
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

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

variable {E : Type*} [TopologicalSpace E] [SeparableSpace E] [Nonempty E]
    {test : E → RealField → ℝ} {Y : RealField → ℝ}
    {G : ProbabilityMeasure RealField → ℝ}

theorem SpaceTimeLimits.common_grid (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hf : FollowsScale V F G) (hc : ∀ z, Continuous (test z))
    (hx : ∀ X, Continuous fun z => test z X)
    (hY : ∀ ν, IsScalingLimit V ν →
      Integrable Y (ν : Measure RealField) ∧ (∫ X, Y X ∂(ν : Measure RealField)) = G ν ∧
        ∀ᵐ X ∂(ν : Measure RealField), 0 ≤ Y X ∧
          (∀ z, test z X ≤ Y X) ∧ ∃ z, test z X = Y X)
    (he : 0 < ε) :
    ∃ k, (∀ᶠ n in atTop, F n ≤ bestExpected test k (V n) + ε) ∧
      ∀ Q, IsScalingLimit V Q → G Q - bestExpected test k Q ∈ Icc 0 ε := by
  have ht (ν) (hν : IsScalingLimit V ν) :
      Tendsto (fun j => bestExpected test j ν) atTop (𝓝 (G ν)) := by
    obtain ⟨hi,he',hh⟩ := hY _ hν
    rw [← he']
    exact bestExpected_tendsto hc hx hi hh
  obtain ⟨k,hk,hb⟩ := h.uniform_below hf (bestExpected_continuous V hc)
    (fun _ _ hle => bestExpected_mono hc hle) ht he
  refine ⟨k,hk,?_⟩
  intro Q hQ
  have hh : bestExpected test k Q ≤ G Q := le_of_tendsto_of_tendsto
    tendsto_const_nhds (ht _ hQ)
    ((eventually_ge_atTop k).mono fun _ hj => bestExpected_mono hc hj Q)
  exact ⟨sub_nonneg.mpr hh,by linarith only [hb _ hQ]⟩

theorem SpaceTimeLimits.two_grid (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (ht : 0 < t) (he : 0 < ε) :
    ∃ k, (∀ᶠ n in atTop, midpointSaving m (t*n) / A n ≤
      bestExpected (twoTest t) k (V n) + ε) ∧
      ∀ Q, IsScalingLimit V Q →
        midpointSaving (limitBias Q) t - bestExpected (twoTest t) k Q ∈ Icc 0 ε := by
  refine h.common_grid (Y := twoSaving t) (h.follows_saving hK hc₀ hc₁ hβ ht)
    (twoTest_continuous ht) (twoTest_sites ht) ?_ he
  intro Q hQ
  have hd := h.directed hK hQ
  obtain ⟨hi,he'⟩ := hd.two_mean (h.profile hQ) ht
  exact ⟨hi,he',hd.regular.mono fun _ hx => twoTest_best ht hx.1⟩

end FPP3
