module

public import FPP3.Braids.ShellScores
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite witnesses for the indices spoiled across all shells
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε C D K T M R u v : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y : ℕ → Ω → E}
variable {A : ℕ → ℕ → Set E} {F : ℕ → Ω → ℝ}


open scoped Classical

noncomputable def spoiled (A : ℕ → ℕ → Set E) (Y : ℕ → Ω → E) (S : Finset ℕ)
    (ω : Ω) : Finset ℕ :=
  S.filter fun k => ∃ j, Y j ω ∈ A j k

noncomputable def shellFailures (A : ℕ → ℕ → Set E) (Y : ℕ → Ω → E) (S : Finset ℕ)
    (N : ℕ) (ω : Ω) : Finset ℕ :=
  S.filter fun k => ∃ j < N, Y j ω ∈ A j k

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem shellFailures_mono (A : ℕ → ℕ → Set E) (Y : ℕ → Ω → E) (S : Finset ℕ)
    (ω : Ω) : Monotone fun N => shellFailures A Y S N ω := by
  intro m n h k hk
  obtain ⟨hk,j,hj,hy⟩ := Finset.mem_filter.mp hk
  exact Finset.mem_filter.mpr ⟨hk,j,hj.trans_le h,hy⟩

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem shellFailures_exhaust (A : ℕ → ℕ → Set E) (Y : ℕ → Ω → E) (S : Finset ℕ)
    (ω : Ω) : ∃ N, spoiled A Y S ω ⊆ shellFailures A Y S N ω := by
  have hh (k : ℕ) (hk : k ∈ spoiled A Y S ω) :
      ∀ᶠ n in atTop, k ∈ shellFailures A Y S n ω := by
    obtain ⟨hk,j,hj⟩ := Finset.mem_filter.mp hk
    filter_upwards [eventually_gt_atTop j] with n hn
    exact Finset.mem_filter.mpr ⟨hk,j,hn,hj⟩
  have he := (eventually_all_finset (spoiled A Y S ω)).mpr hh
  obtain ⟨N,hN⟩ := he.exists
  exact ⟨N,fun _ hk => hN _ hk⟩

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem shellFailures_count (A : ℕ → ℕ → Set E) (Y : ℕ → Ω → E) (S : Finset ℕ)
    (N : ℕ) (ω : Ω) :
    ((shellFailures A Y S N ω).card:ℝ) ≤
      ∑ j ∈ Finset.range N, shellScore A S j (Y j ω) := by
  let G (j : ℕ) := S.filter fun k => Y j ω ∈ A j k
  have he : shellFailures A Y S N ω ⊆ (Finset.range N).biUnion G := by
    intro k hk
    obtain ⟨hk,j,hj,hy⟩ := Finset.mem_filter.mp hk
    exact Finset.mem_biUnion.mpr ⟨j,Finset.mem_range.mpr hj,Finset.mem_filter.mpr ⟨hk,hy⟩⟩
  have hh := (Finset.card_le_card he).trans Finset.card_biUnion_le
  simp_rw [shellScore_card]
  exact_mod_cast hh

end FPP3
