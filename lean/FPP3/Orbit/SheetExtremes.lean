module

public import FPP3.Orbit.SheetWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Extremal cumulative changes for the same two sheet laws at every horizon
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

/-- The order of quantifiers is important. Both witnesses are chosen
before the number of doublings. -/
theorem SpaceTimeLimits.sheet_extremes (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) :
    ∃ Q R, ReachedSheet V Q ∧ ReachedSheet V R ∧
      ∀ j : ℕ, sheetChange Q j ≤ lowerIndex A*j ∧ upperIndex A*j ≤ sheetChange R j := by
  obtain ⟨hl,hu⟩ := h.saving_sharp hp hT hc hK hc₀ hc₁ hβ
  have hr := h.saving_ratios hp hK hc₀ hc₁ hβ
  obtain ⟨Q,hQ,hq⟩ := hr.support (d := -1) (κ := lowerIndex A) h
    (by simpa only [neg_one_mul] using hl)
  obtain ⟨R,hR,hr'⟩ := hr.support (d := 1) (κ := upperIndex A) h
    (by simpa only [one_mul] using hu)
  have ho := h.saving_orbit hp hK hc₀ hc₁ hβ (fun _ hx => (hs _ hx).1)
  refine ⟨sheetState Q,sheetState R,⟨Q,hQ,rfl⟩,⟨R,hR,rfl⟩,?_⟩
  intro j
  have hh : 1 ≤ (2:ℝ)^j := one_le_pow₀ (by norm_num)
  have h₁ := hq _ hh
  have h₂ := hr' _ hh
  have ht := log_pos (by norm_num : (1:ℝ) < 2)
  rw [hs.total ho hQ,hs.total ho hR,savingChange,savingChange,div_le_iff₀ ht,le_div_iff₀ ht]
  rw [log_pow] at h₁ h₂
  exact ⟨by linarith only [h₁],by linarith only [h₂]⟩

theorem SpaceTimeLimits.sheet_growth (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (ha : a < lowerIndex A) (hb : upperIndex A < b) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (j : ℕ) Q, ReachedSheet V Q →
      a*j-C ≤ sheetChange Q j ∧ sheetChange Q j ≤ b*j+C := by
  obtain ⟨C,hC,hw⟩ := h.saving_growth hp hT hc hK hc₀ hc₁ hβ ha hb
  have ho := h.saving_orbit hp hK hc₀ hc₁ hβ (fun _ hx => (hs _ hx).1)
  refine ⟨C,hC,?_⟩
  rintro j Q ⟨ν,hν,rfl⟩
  rw [hs.total ho hν]
  exact hw j _ hν

end FPP3
