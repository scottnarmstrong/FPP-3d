module

public import FPP3.Orbit.FollowsScale
public import FPP3.Orbit.Ancestors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The set of possible values of the sheet multiplier is compact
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

variable {G : ProbabilityMeasure RealField → ℝ}

theorem SpaceTimeLimits.compact_observation (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hf : FollowsScale V F G) :
    IsCompact (G '' {ν | IsScalingLimit V ν}) ∧ (G '' {ν | IsScalingLimit V ν}).Nonempty := by
  constructor
  · rw [isCompact_iff_isSeqCompact]
    intro x hx
    have hh (i : ℕ) : ∃ n : ℝ, (i:ℝ) ≤ n ∧ dist (x i) (F n) < timeMesh i := by
      obtain ⟨Q,⟨L,hL,hQ⟩,he⟩ := hx i
      obtain ⟨j,hj,hj'⟩ := ((hL.eventually (eventually_ge_atTop (i:ℝ))).and
        (Metric.tendsto_nhds.mp (hf L Q hL hQ) _ (timeMesh_pos i))).exists
      exact ⟨L j,hj,by rwa [dist_comm,← he]⟩
    choose N hn he using hh
    have hl := tendsto_atTop_mono hn tendsto_natCast_atTop_atTop
    obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 N hl
    have hL := hl.comp hτ.tendsto_atTop
    refine ⟨G Q,⟨Q,⟨N ∘ τ,hL,hQ⟩,rfl⟩,τ,hτ,Metric.tendsto_nhds.mpr ?_⟩
    intro δ hδ
    filter_upwards [Metric.tendsto_nhds.mp (hf (N ∘ τ) Q hL hQ) _ (half_pos hδ),
      (timeMesh_tendsto.comp hτ.tendsto_atTop).eventually
        (gt_mem_nhds (half_pos hδ))] with i hi hi'
    exact lt_of_le_of_lt (dist_triangle _ (F (N (τ i))) _)
      ((add_lt_add ((he _).trans hi') hi).trans_eq (add_halves δ))
  obtain ⟨τ,Q,hτ,hQ⟩ := h.2.1 (fun j => (j:ℝ)) tendsto_natCast_atTop_atTop
  exact ⟨G Q,Q,⟨fun j => (τ j:ℝ),tendsto_natCast_atTop_atTop.comp hτ.tendsto_atTop,hQ⟩,rfl⟩

noncomputable def sheetValues (V : ℝ → ProbabilityMeasure RealField) : Set ℝ :=
  fourSheetRatio '' {Q | ReachedSheet V Q}

theorem SpaceTimeLimits.compact_ratios (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) :
    IsCompact (sheetValues V) ∧ (sheetValues V).Nonempty := by
  have he : sheetValues V = (fun ν => savingRatio ν 2) '' {ν | IsScalingLimit V ν} := by
    ext x
    constructor
    · rintro ⟨Q,⟨ν,hν,rfl⟩,rfl⟩
      exact ⟨ν,hν,(hs _ hν).2.2.2.1.symm⟩
    rintro ⟨ν,hν,rfl⟩
    exact ⟨sheetState ν,⟨ν,hν,rfl⟩,(hs _ hν).2.2.2.1⟩
  rw [he]
  refine h.compact_observation (F := fun n => midpointSaving m (2*n) / midpointSaving m n) ?_
  exact fun _ _ hL hQ => ((h.saving_ratios hp hK hc₀ hc₁ hβ).2 _ _ hL hQ _
    (by norm_num : (0:ℝ) < 2)).2

end FPP3
