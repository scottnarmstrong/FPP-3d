module

public import FPP3.Braids.RowThreshold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform slab thresholds on a macroscopic range
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem tendsto_recordAmplitude (hM : 0 < M) :
    Tendsto (recordAmplitude M) atTop atTop := by
  unfold recordAmplitude
  exact Tendsto.const_mul_atTop (mul_pos (by norm_num : (0:ℝ) < 2) hM)
    (tendsto_atTop_mono (fun j => by linarith : ∀ j : ℕ, (j:ℝ) ≤ (j:ℝ)+1)
      tendsto_natCast_atTop_atTop)

theorem eventual_row_threshold (h : CriticalRecords P F M L)
    (hc : 0 < c) (hN : 1 ≤ N) (hC : 0 < C) (m : ℕ) :
    ∀ᶠ j in atTop, 1 ≤ recordAmplitude M j ∧
      ∀ s, c*(L j) ≤ s → 3*s ≤ L j →
        RowThreshold m N C (recordAmplitude M j) (criticalIndex j) s (L j) := by
  have hw := (critical_width_ratio h).const_mul (4*√m)
  rw [mul_zero] at hw
  obtain ⟨R,hR⟩ := eventually_atTop.mp
    (eventual_slab_logs hN hC (by norm_num : (0:ℝ) < 3/10))
  have hl := Tendsto.const_mul_atTop hc (tendsto_critical_length h)
  filter_upwards [(tendsto_recordAmplitude h.1).eventually (eventually_ge_atTop 1),
    hw.eventually (ge_mem_nhds (by positivity : 0 < c/128)),
    hl.eventually (eventually_ge_atTop (max 256 R))] with j hA hw' hs
  refine ⟨hA,?_⟩
  intro s hmin hmax
  have h₁ := (le_max_left _ _).trans (hs.trans hmin)
  have h₂ := (le_max_right _ _).trans (hs.trans hmin)
  have hp : 0 < s := by linarith only [h₁]
  exact ⟨h₁,hmax,relative_width_bound (recordAmplitude_pos h.1 _) (criticalIndex_pos j).le
    hp (by linarith only [hp,hmax]) hmin hw',hR s h₂ hA (criticalIndex_bounds j).1⟩

end FPP3
