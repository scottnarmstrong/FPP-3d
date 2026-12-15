module

public import FPP3.Braids.SliceFamily
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The simultaneous modulus implies equicontinuity at every point
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {F₀ : BraidPair → ℝ} {w : BraidPair} {N n : ℕ}
variable {ρ : ℕ → ℝ}

theorem sliceFamily_equicontinuous (K : ℝ) (hρ : ∀ n, 0 < ρ n) :
    Equicontinuous (ContinuousMap.toFun ∘ ((↑) : sliceFamily K ρ → BraidSlice)) := by
  intro w
  rw [Metric.equicontinuousAt_iff]
  intro ε hε
  obtain ⟨n,hn,he⟩ := sliceFamily_scale w hε
  refine ⟨min 1 (ρ n),lt_min zero_lt_one (hρ n),?_⟩
  intro v hv S
  have hd := (lt_min_iff.mp hv)
  have hw : ‖w‖ ≤ (n:ℝ)+1 := by linarith only [hn]
  have hv' : ‖v‖ ≤ (n:ℝ)+1 := by
    have hh := norm_sub_norm_le v w
    rw [← dist_eq_norm] at hh
    linarith only [hd.1,hh,hn]
  rw [Real.dist_eq]
  exact ((S.property.2 n) w v hw hv' (by rw [dist_comm]; exact hd.2.le)).trans_lt he

end FPP3
