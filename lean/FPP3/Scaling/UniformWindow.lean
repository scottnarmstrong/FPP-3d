module

public import FPP3.Scaling.WindowHigh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform bounds on the family of all large reference distances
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

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsFiniteMeasure P]
    {U : ℝ → Ω → RealField} {m : ℕ} {B η δ : ℝ}

theorem WindowControl.mono {F : RealChord → ℝ} (h : WindowControl F m α B η ε)
    {B' η' : ℝ} (hB : B ≤ B') (hη : η' ≤ η) : WindowControl F m α B' η' ε :=
  fun z hz => ⟨(h z hz).1.trans hB,fun _ hp hd => (h z hz).2 _ hp (hd.trans hη)⟩

theorem uniform_window_control (hδ : 0 < δ)
    (he : ∀ N : ℝ, T ≤ N → ∃ B η, 0 < η ∧ ∀ n ∈ Icc T N, ∀ ω,
      WindowControl (U n ω) m α B η ε)
    (hl : ∀ L : ℕ → ℝ, Tendsto L atTop atTop → ∃ (φ : ℕ → ℕ) (B η : ℝ),
      StrictMono φ ∧ 0 < η ∧ ∀ᶠ j in atTop,
        P.real {ω | ¬ WindowControl (U (L (φ j)) ω) m α B η ε} ≤ δ) :
    ∃ B η, 0 < η ∧ ∀ n : ℝ, T ≤ n →
      P.real {ω | ¬ WindowControl (U n ω) m α B η ε} ≤ δ := by
  by_contra! hbad
  choose L hL h using fun j : ℕ => hbad (j:ℝ) (timeMesh j) (timeMesh_pos j)
  have ht : Tendsto L atTop atTop := by
    refine tendsto_atTop.2 fun N => ?_
    obtain ⟨B,η,hη,hb⟩ := he (max T N) (le_max_left _ _)
    filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop B),
      timeMesh_tendsto.eventually (ge_mem_nhds hη)] with j hj hj'
    by_contra! hn
    have hc (ω) := (hb _ ⟨hL j,hn.le.trans (le_max_right _ _)⟩ ω).mono hj hj'
    have hh := h j
    simp only [hc,not_true_eq_false,Set.ofPred_false,measureReal_empty] at hh
    exact hδ.not_gt hh
  obtain ⟨φ,B,η,hφ,hη,hh⟩ := hl L ht
  obtain ⟨j,hj,hb,hm⟩ :=
    (hh.and (hφ.tendsto_atTop.eventually
      ((tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop B)).and
      (timeMesh_tendsto.eventually (ge_mem_nhds hη))))).exists
  refine (h (φ j)).not_ge ((measureReal_mono ?_).trans hj)
  exact fun _ hω hg => hω (hg.mono hb hm)

end FPP3
