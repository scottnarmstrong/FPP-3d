module

public import FPP3.Braids.FinitePatchApprox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common sequence of finite expansions for countably many tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {S C : Set E} {η δ : ℝ} {n : ℕ} {φ : J → 𝓓((⊤ : Opens E), ℝ)}
variable {ε B : ℝ}


variable [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]

theorem finite_patch_prefix {I : Set J} (hI : I.Finite)
    (φ : J → 𝓓((⊤ : Opens E), ℝ)) (hε : 0 < ε) :
    ∃ (n : ℕ) (x : Fin n → E) (ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)),
      Pairwise (Disjoint on fun i => tsupport ⇑(ψ i)) ∧
      ∀ j ∈ I, (∫ y, (patchTest x ψ (φ j) y - φ j y)^2) ≤ ε := by
  let : Fintype I := hI.fintype
  obtain ⟨n,x,ψ,hd,he⟩ := finite_patch_approx (fun j : I => φ j.val) hε
  exact ⟨n,x,ψ,hd,fun j hj => he ⟨j,hj⟩⟩

theorem countable_patch_approx [Countable J] (φ : J → 𝓓((⊤ : Opens E), ℝ)) :
    ∃ (N : ℕ → ℕ) (x : ∀ k, Fin (N k) → E) (ψ : ∀ k, Fin (N k) → 𝓓((⊤ : Opens E), ℝ)),
      (∀ k, Pairwise (Disjoint on fun i => tsupport ⇑(ψ k i))) ∧
      ∀ j, Summable (fun k => ∫ y, (patchTest (x k) (ψ k) (φ j) y - φ j y)^2) := by
  obtain ⟨u,hu⟩ := Countable.exists_injective_nat J
  have hh (k : ℕ) : (u ⁻¹' Iic k).Finite := (finite_Iic k).preimage hu.injOn
  choose N x ψ hd he using fun k => finite_patch_prefix (hh k) φ
    (by positivity : 0 < ((1:ℝ)/2)^k)
  refine ⟨N,x,ψ,hd,?_⟩
  intro j
  refine (summable_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2)
    (by norm_num : (1:ℝ)/2 < 1)).of_norm_bounded_eventually_nat ?_
  filter_upwards [eventually_ge_atTop (u j)] with k hk
  rw [Real.norm_of_nonneg (integral_nonneg (fun _ => sq_nonneg _))]
  exact he k j hk

end FPP3
