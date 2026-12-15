module

public import FPP3.Braids.CriticalEuclidean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Kinetic approximation along deterministic moving endpoints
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
variable {C : ℝ}
variable {R k : ℕ}
variable {ι : Fin 2} {w : ℝ}
variable {τ υ : ℕ → ℝ} {ξ ψ : ℕ → BraidSpace}

theorem moving_window (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y)) :
    ∃ c d B : ℝ, 0 < c ∧ 0 < d ∧ 0 < B ∧ u-t ∈ Icc c d ∧ ‖x‖ ≤ B ∧ ‖y‖ ≤ B ∧
      ∀ᶠ j in atTop, υ j - τ j ∈ Icc c d ∧ ‖ξ j‖ ≤ B ∧ ‖ψ j‖ ≤ B := by
  let B := ‖x‖ + ‖y‖ + 1
  have hB : 0 < B := by dsimp [B]; positivity
  have hxB : ‖x‖ < B := by dsimp [B]; linarith [norm_nonneg y]
  have hyB : ‖y‖ < B := by dsimp [B]; linarith [norm_nonneg x]
  have hs := sub_pos.mpr htu
  refine ⟨(u-t)/2, u-t+1,B,half_pos hs,by positivity,hB,
    ⟨(half_lt_self hs).le,by linarith⟩,hxB.le,hyB.le,?_⟩
  filter_upwards [(hu.sub ht).eventually (Icc_mem_nhds (half_lt_self hs) (by linarith : u-t < u-t+1)),
    hx.norm.eventually (ge_mem_nhds hxB),hy.norm.eventually (ge_mem_nhds hyB)] with j h₁ h₂ h₃
  exact ⟨h₁,h₂,h₃⟩

theorem moving_excess (h : CriticalRecords P F M L) (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y)) :
    Tendsto (fun j => recordExcess L M j (τ j) (υ j) (ξ j) (ψ j))
      atTop (𝓝 (kinetic (u-t) x y)) := by
  obtain ⟨c,d,B,hc,_,_,_,_,_,hw⟩ := moving_window htu ht hu hx hy
  have hk : Tendsto (fun j => kinetic (υ j-τ j) (ξ j) (ψ j))
      atTop (𝓝 (kinetic (u-t) x y)) :=
    ((hx.dist hy).pow 2).div ((hu.sub ht).const_mul 2)
      (mul_ne_zero (by norm_num) (sub_pos.mpr htu).ne')
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [hw,critical_euclidean h hc B (half_pos hε),
    Metric.tendsto_nhds.mp hk _ (half_pos hε)] with j hj he hd
  refine lt_of_le_of_lt (dist_triangle _ (kinetic (υ j-τ j) (ξ j) (ψ j)) _) ?_
  rw [Real.dist_eq]
  exact (add_lt_add_of_le_of_lt (he _ _ _ _ hj.1.1 hj.2.1 hj.2.2) hd).trans_eq (add_halves ε)

end FPP3
