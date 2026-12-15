module

public import FPP3.Braids.SegmentMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single value and a local modulus bound every compact window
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

theorem segment_bound (h₀ : |F₀ 0| ≤ K) (h : HasSpatialModulus F₀ B η ε)
    (hN : 0 < (N:ℝ)) (hw : ‖w‖ ≤ η*N) (hB : ‖w‖ ≤ B) :
    |F₀ w| ≤ K + N*ε := by
  have hh (n : ℕ) (hn : n ≤ N) : |F₀ (segmentPoint w N n)| ≤ K+n*ε := by
    induction n with
    | zero => simpa only [segmentPoint_zero,Nat.cast_zero,zero_mul,add_zero] using h₀
    | succ n ih =>
      have hn' := Nat.le_of_succ_le hn
      have hk := h _ _ ((segmentPoint_norm hN hn w).trans hB)
        ((segmentPoint_norm hN hn' w).trans hB) (segmentPoint_step hN hw n)
      have ht := abs_sub_abs_le_abs_sub (F₀ (segmentPoint w N (n+1))) (F₀ (segmentPoint w N n))
      rw [Nat.cast_succ]
      linarith only [ht,hk,ih hn']
  simpa only [segmentPoint_end w hN] using hh N le_rfl

end FPP3
