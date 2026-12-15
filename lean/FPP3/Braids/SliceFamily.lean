module

public import FPP3.Braids.SegmentBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A family of spatial slices specified by countably many bounds
-/

@[expose] public section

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

def sliceFamily (K : ℝ) (ρ : ℕ → ℝ) : Set BraidSlice :=
  {S | |S 0| ≤ K ∧ ∀ n : ℕ, HasSpatialModulus S ((n:ℝ)+1) (ρ n) (1/((n:ℝ)+1))}

theorem sliceFamily_range (K : ℝ) (hρ : ∀ n, 0 < ρ n) (w : BraidPair) :
    ∃ B : ℝ, ∀ S ∈ sliceFamily K ρ, |S w| ≤ B := by
  obtain ⟨n,hn⟩ := exists_nat_ge ‖w‖
  obtain ⟨N,hN,hw⟩ := segment_count w (hρ n)
  exact ⟨K+N*(1/((n:ℝ)+1)),fun S hS =>
    segment_bound hS.1 (hS.2 n) hN hw (by linarith only [hn])⟩

theorem sliceFamily_scale (w : BraidPair) (hε : 0 < ε) :
    ∃ n : ℕ, ‖w‖ ≤ (n:ℝ) ∧ 1/((n:ℝ)+1) < ε := by
  have hh := (tendsto_natCast_atTop_atTop (R := ℝ)).eventually (eventually_ge_atTop ‖w‖)
  exact (hh.and (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε))).exists

end FPP3
