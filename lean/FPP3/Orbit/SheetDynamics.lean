module

public import FPP3.Orbit.UnitZoom
public import FPP3.Orbit.FiniteTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Dynamics seen by a single centered sheet law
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

variable {Q : Measure BraidSlice}

/-- Reachability refers to a fixed original model. -/
def ReachedSheet (V : ℝ → ProbabilityMeasure RealField) (Q : Measure BraidSlice) : Prop :=
  ∃ D, IsScalingLimit V D ∧ sheetState D = Q

def SheetDynamics (V : ℝ → ProbabilityMeasure RealField) : Prop :=
  ∀ D, IsScalingLimit V D →
    IsScalingLimit V (zoomTwo D) ∧ sheetSaving (sheetState D) = 1 ∧
    0 < fourSheetRatio (sheetState D) ∧ fourSheetRatio (sheetState D) = savingRatio D 2 ∧
      doubleSheet (sheetState D) = sheetState (zoomTwo D)

theorem SpaceTimeLimits.sheet_dynamics (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ∀ Q, IsScalingLimit V Q → IsScalingLimit V (zoomTwo Q)) :
    SheetDynamics V := by
  intro D hD
  have hb : 0 < savingUnit D 1 := by
    obtain ⟨L,hL,hν⟩ := hD
    exact (h.saving_limit hK hc₀ hc₁ hβ hL hν zero_lt_one).1
  obtain ⟨hu,hr,hd⟩ := (h.directed hK hD).sheet_step (h.profile hD) hb
  have hs := (h.saving_ratios hp hK hc₀ hc₁ hβ).positive hD (by norm_num : (0:ℝ) < 2)
  exact ⟨hz D hD,hu,hr.symm ▸ hs,hr,hd⟩

theorem SheetDynamics.step (h : SheetDynamics V) (hQ : ReachedSheet V Q) :
    ReachedSheet V (doubleSheet Q) ∧ sheetSaving Q = 1 ∧ 0 < fourSheetRatio Q := by
  obtain ⟨D,hD,rfl⟩ := hQ
  obtain ⟨hz,hu,hp,_,hd⟩ := h D hD
  exact ⟨⟨zoomTwo D,hz,hd.symm⟩,hu,hp⟩

noncomputable def sheetChange (Q : Measure BraidSlice) (n : ℕ) : ℝ :=
  ∑ j ∈ Finset.range n, log (fourSheetRatio (doubleSheet^[j] Q)) / log 2

theorem sheetChange_one (Q : Measure BraidSlice) :
    sheetChange Q 1 = log (fourSheetRatio Q) / log 2 := by simp [sheetChange]

theorem SheetDynamics.orbit (h : SheetDynamics V) :
    AdditiveOrbit (ReachedSheet V) doubleSheet sheetChange := by
  intro Q hQ
  refine ⟨(h.step hQ).1,by simp [sheetChange],?_⟩
  intro n
  rw [sheetChange_one,sheetChange,Finset.sum_range_succ',add_comm]
  simp only [Function.iterate_succ_apply,Function.iterate_zero_apply,sheetChange]

theorem SheetDynamics.total (h : SheetDynamics V)
    (hs : AdditiveOrbit (IsScalingLimit V) zoomTwo savingChange)
    (hν : IsScalingLimit V ν) (n : ℕ) :
    sheetChange (sheetState ν) n = savingChange ν n := by
  induction n generalizing ν with
  | zero => rw [(hs _ hν).2.1]; simp [sheetChange]
  | succ n ih =>
    obtain ⟨hz,_,_,hr,hd⟩ := h ν hν
    have hQ : ReachedSheet V (sheetState ν) := ⟨ν,hν,rfl⟩
    rw [(h.orbit _ hQ).2.2 n,sheetChange_one,hd,ih hz,(hs _ hν).2.2 n,hr,
      show savingChange ν 1 = log (savingRatio ν 2) / log 2 by rw [savingChange,pow_one]]

end FPP3
