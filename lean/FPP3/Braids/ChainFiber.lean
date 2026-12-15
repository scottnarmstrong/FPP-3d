module

public import FPP3.Braids.NestedChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing conditional costs over one partition of the remaining sites
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


theorem chain_fiber {g : ι → κ} {v : ι → ℝ} {w : κ → ℝ}
    (hC : 0 ≤ C) (h : ∀ z ∈ G.image g,
      ∑ o ∈ G with g o = z, v o ≤ C * w z)
    (hw : ∑ z ∈ G.image g, w z ≤ D) :
    ∑ o ∈ G, v o ≤ C * D := by
  rw [← Finset.sum_fiberwise_of_maps_to (fun _ => Finset.mem_image_of_mem g) v]
  refine (Finset.sum_le_sum h).trans ?_
  rw [← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left hw hC

theorem ChainEdge.transfer (h : ChainEdge μ F f J S P ξ)
    (hi : i ∈ S) (hj : j ∈ S) (hij : i+P ≤ j)
    (hG : ∀ o ∈ G, f i o = y) (hE : MeasurableSet[F i y] E)
    (hz : z ∈ G.image (f j)) :
    MeasurableSet[F j z] (E ∩ J i y j z) := by
  obtain ⟨o,ho,rfl⟩ := Finset.mem_image.mp hz
  obtain ⟨h₁,h₂⟩ := (h i hi j hj hij).1 o
  rw [hG o ho] at h₁ h₂
  exact (h₁ _ hE).inter h₂

theorem chain_step {Z : ι → Set Ω}
    (h : ChainEdge μ F f J S P ξ)
    (hi : i ∈ S) (hj : j ∈ S) (hij : i+P ≤ j)
    (hG : ∀ o ∈ G, f i o = y) (hE : MeasurableSet[F i y] E)
    (hC : 0 ≤ C) (hZ : ∀ z (U : Finset ι), (∀ o ∈ U, f j o = z) →
      ∀ D, MeasurableSet[F j z] D → ∑ o ∈ U, μ.real (D ∩ Z o) ≤ C * μ.real D) :
    ∑ o ∈ G, μ.real (E ∩ (J i (f i o) j (f j o) ∩ Z o)) ≤ C * (ξ * μ.real E) := by
  refine chain_fiber (g:=f j) (w:=fun z => μ.real (E ∩ J i y j z)) hC ?_
    ((h i hi j hj hij).2 y G hG E hE)
  intro z hz
  refine le_trans ?_ (hZ z (G.filter (fun o => f j o = z))
    (fun _ ho => (Finset.mem_filter.mp ho).2) _ (h.transfer hi hj hij hG hE hz))
  refine le_of_eq (Finset.sum_congr rfl fun o ho => ?_)
  rw [hG o (Finset.mem_filter.mp ho).1,(Finset.mem_filter.mp ho).2,inter_assoc]

end FPP3
