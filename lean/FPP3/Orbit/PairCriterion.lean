module

public import FPP3.Orbit.SheetExtremes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A comparison test for the width of the exponent interval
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

/-- Under any strict bound on the width the same horizon works for all
pairs. In the converse test the horizon may depend on the pair. -/
theorem SpaceTimeLimits.common_width (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (he : upperIndex A - lowerIndex A < ε) :
    ∀ᶠ j : ℕ in atTop, ∀ Q R, ReachedSheet V Q → ReachedSheet V R →
      sheetChange Q j - sheetChange R j < ε*j := by
  let d := (ε-(upperIndex A - lowerIndex A))/4
  have hd : 0 < d := by unfold d; linarith only [he]
  obtain ⟨C,_,hw⟩ := h.sheet_growth hp hT hc hK hc₀ hc₁ hβ hs
    (sub_lt_self _ hd) (lt_add_of_pos_right _ hd)
  filter_upwards [tendsto_natCast_atTop_atTop.eventually
    (eventually_gt_atTop (C/d))] with j hj
  intro Q R hQ hR
  have hh := (div_lt_iff₀ hd).mp hj
  have hu := (hw j Q hQ).2
  have hl := (hw j R hR).1
  unfold d at hh hu hl
  linarith only [hh,hu,hl]

theorem SpaceTimeLimits.width_test (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) :
    upperIndex A - lowerIndex A < ε ↔
      ∀ Q R, ReachedSheet V Q → ReachedSheet V R → ∃ j : ℕ, 0 < j ∧
        sheetChange Q j - sheetChange R j < ε*j := by
  constructor
  · intro he Q R hQ hR
    obtain ⟨j,hj,hj'⟩ := ((eventually_gt_atTop 0).and
      (h.common_width hp hT hc hK hc₀ hc₁ hβ hs he)).exists
    exact ⟨j,hj,hj' Q R hQ hR⟩
  intro hh
  obtain ⟨Q,R,hQ,hR,he⟩ := h.sheet_extremes hp hT hc hK hc₀ hc₁ hβ hs
  obtain ⟨j,hj,hh'⟩ := hh R Q hR hQ
  apply (mul_lt_mul_iff_left₀ (by positivity : 0 < (j:ℝ))).mp
  linarith only [hh',(he j).1,(he j).2]

theorem SpaceTimeLimits.pair_criterion (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) :
    (∃ k : ℝ, (lowerIndex A = k ∧ upperIndex A = k) ∧
      Tendsto (fun n => log (A n) / log n) atTop (𝓝 k) ∧
      ∀ ν, IsScalingLimit V ν → FieldExponent ν k) ↔
    ∀ Q R, ReachedSheet V Q → ReachedSheet V R → ∀ δ : ℝ, 0 < δ → ∃ j : ℕ, 0 < j ∧
      sheetChange Q j - sheetChange R j < δ*j := by
  constructor
  · rintro ⟨k,⟨hl,hu⟩,_⟩ Q R hQ hR δ hδ
    exact (h.width_test hp hT hc hK hc₀ hc₁ hβ hs).mp
      (by rw [hl,hu,sub_self]; exact hδ) Q R hQ hR
  intro hh
  have he : upperIndex A = lowerIndex A := by
    refine le_antisymm ?_ (hp.sharp hT hc).1.2.1
    by_contra! hbad
    have hu := (h.width_test hp hT hc hK hc₀ hc₁ hβ hs
      (ε := upperIndex A - lowerIndex A)).mpr
      (fun Q R hQ hR => hh Q R hQ hR _ (sub_pos.mpr hbad))
    exact (lt_irrefl _ hu)
  exact ⟨lowerIndex A,⟨rfl,he⟩,hp.exponent hT hc rfl he,
    fun _ hν => h.all_exponents hp hT hc hc₀ hc₁ rfl he hν⟩

end FPP3
