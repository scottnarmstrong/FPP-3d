module

public import FPP3.Orbit.FourTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A common finite list of four-slab itineraries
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

noncomputable def totalFour (g : ℝ → ℝ) : ℝ :=
  2*midpointSaving g 1 + midpointSaving g 2

theorem DirectedLaw.four_mean (hν : DirectedLaw ν)
    (hp : ProfileBounds ν c c₀ c₁ α β) :
    Integrable fourSaving (ν : Measure RealField) ∧
    (∫ X, fourSaving X ∂(ν : Measure RealField)) = totalFour (limitBias ν) := by
  obtain ⟨i₁,h₁⟩ := hν.raw_mean hp (by norm_num : (0:ℝ) < 1)
  obtain ⟨i₂,h₂⟩ := hν.raw_mean hp (by norm_num : (1:ℝ) < 2)
  obtain ⟨i₃,h₃⟩ := hν.raw_mean hp (by norm_num : (2:ℝ) < 3)
  obtain ⟨i₄,h₄⟩ := hν.raw_mean hp (by norm_num : (3:ℝ) < 4)
  obtain ⟨i,h'⟩ := hν.raw_mean hp (by norm_num : (0:ℝ) < 4)
  have ih : Integrable (fourCost 0) (ν : Measure RealField) := (i₁.add i₂).add (i₃.add i₄)
  refine ⟨ih.sub i,?_⟩
  unfold fourSaving
  rw [integral_sub ih i,h']
  have i₁₂ : Integrable (fun X => realCost X 0 1 0 0 + realCost X 1 2 0 0)
      (ν : Measure RealField) := i₁.add i₂
  have i₃₄ : Integrable (fun X => realCost X 2 3 0 0 + realCost X 3 4 0 0)
      (ν : Measure RealField) := i₃.add i₄
  simp only [fourCost,Prod.fst_zero,Prod.snd_zero]
  rw [integral_add i₁₂ i₃₄,integral_add i₁ i₂,integral_add i₃ i₄,h₁,h₂,h₃,h₄]
  norm_num [totalFour,midpointSaving]
  ring

theorem SpaceTimeLimits.four_grid (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1) (he : 0 < ε) :
    ∃ k, (∀ᶠ n in atTop, (2*midpointSaving m n + midpointSaving m (2*n)) / A n ≤
      bestExpected fourTest k (V n) + ε) ∧
      ∀ Q, IsScalingLimit V Q →
        totalFour (limitBias Q) - bestExpected fourTest k Q ∈ Icc 0 ε := by
  have hf : FollowsScale V (fun n => (2*midpointSaving m n + midpointSaving m (2*n)) / A n)
      (fun Q => totalFour (limitBias Q)) := by
    intro L Q hL hQ
    have h₁ := h.follows_saving hK hc₀ hc₁ hβ zero_lt_one L Q hL hQ
    have h₂ := h.follows_saving hK hc₀ hc₁ hβ (by norm_num : (0:ℝ)<2) L Q hL hQ
    simpa only [one_mul,add_div,mul_div_assoc,totalFour] using (h₁.const_mul 2).add h₂
  refine h.common_grid (Y := fourSaving) hf fourTest_continuous fourTest_sites ?_ he
  intro Q hQ
  have hd := h.directed hK hQ
  obtain ⟨hi,he'⟩ := hd.four_mean (h.profile hQ)
  exact ⟨hi,he',hd.regular.mono fun _ hx => fourTest_best hx.1⟩

end FPP3
