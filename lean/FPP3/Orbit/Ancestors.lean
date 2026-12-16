module

public import FPP3.Orbit.SheetDynamics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Every attainable sheet law comes from arbitrarily many finer independent slabs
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

def SheetAncestors (V : ℝ → ProbabilityMeasure RealField) : Prop :=
  ∀ Q, ReachedSheet V Q → ∀ j : ℕ,
    ∃ R, ReachedSheet V R ∧ doubleSheet^[j] R = Q

theorem SpaceTimeLimits.ancestors (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hs : SheetDynamics V)
    (hz : ∀ D, IsScalingLimit V D →
      IsScalingLimit V (zoomLaw D (by norm_num : (0:ℝ) < 1/2))) :
    SheetAncestors V := by
  have hh (Q) (hQ : ReachedSheet V Q) : ∃ R, ReachedSheet V R ∧ doubleSheet R = Q := by
    obtain ⟨D,hD,rfl⟩ := hQ
    have hu := hz D hD
    have he := (hs _ hu).2.2.2.2
    refine ⟨_,⟨_,hu,rfl⟩,he.trans ?_⟩
    have hp := h.profile hD
    have ht : (0:ℝ) < 1/2 := by norm_num
    have hf := (hp.2 _ ht).1
    have hi := zoom_law_mul ht (by norm_num : (0:ℝ) < 2) hf
    norm_num at hi
    have he' : zoomTwo (zoomLaw D ht) = D := hi.trans (zoom_law_one hp)
    exact congrArg sheetState he'
  intro Q hQ j
  induction j with
  | zero => exact ⟨Q,hQ,rfl⟩
  | succ j ih =>
    obtain ⟨R,hR,hr⟩ := ih
    obtain ⟨S,hS,he⟩ := hh _ hR
    exact ⟨S,hS,by rw [Function.iterate_succ_apply,he,hr]⟩

/-- It suffices to control the output of a fixed number of doublings
on any class known to contain the reachable laws. -/
theorem SheetAncestors.reduce {P B : Measure BraidSlice → Prop}
    (h : SheetAncestors V) (hp : ∀ Q, ReachedSheet V Q → P Q) {j : ℕ}
    (hb : ∀ Q, P Q → B (doubleSheet^[j] Q)) : ∀ Q, ReachedSheet V Q → B Q := by
  intro Q hQ
  obtain ⟨R,hR,rfl⟩ := h _ hQ j
  exact hb _ (hp _ hR)

end FPP3
