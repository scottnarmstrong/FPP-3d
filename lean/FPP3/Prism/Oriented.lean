module

public import FPP3.Prism.LaggedCollision
import Mathlib.Tactic.Linarith

/-!
# Using both orientations of the same crossing record

Reverse the order of the planes for observations from the far endpoint.
The original curve and its first visits are unchanged.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric Finset
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {J : Finset ℕ} {n q : ℕ} {τ A : ℝ}

theorem order_planes (hτ : |τ| = 1) (hJ : J ⊆ Finset.range n) :
    ∃ (K : Finset ℕ) (e : ℕ → ℕ), K.card = J.card ∧
      (∀ i ∈ K, e i ∈ J) ∧ (∀ i ∈ K, ∀ j ∈ K, τ * ((e j : ℝ) - e i) = (j : ℝ) - i) ∧
      ∀ F : ℕ → ℝ, (∑ i ∈ K, F (e i)) = ∑ i ∈ J, F i := by
  rcases (abs_eq zero_le_one).mp hτ with rfl|rfl
  · exact ⟨J, id, rfl, fun _ h => h, fun _ _ _ _ => one_mul _, fun _ => rfl⟩
  let e := fun i => n - i
  have he (i) (hi : i ∈ J) : e (e i) = i := Nat.sub_sub_self (mem_range.mp (hJ hi)).le
  have hi : Set.InjOn e (↑J : Set ℕ) := by
    intro i hi j hj h
    exact (he i hi).symm.trans ((congrArg e h).trans (he j hj))
  have hl (i) (hi : i ∈ J.image e) : i ≤ n := by
    obtain ⟨j, _, rfl⟩ := mem_image.mp hi
    exact Nat.sub_le _ _
  refine ⟨J.image e, e, card_image_of_injOn hi, ?_, ?_, ?_⟩
  · intro i hi
    obtain ⟨j, hj, rfl⟩ := mem_image.mp hi
    rwa [he j hj]
  · intro i hi j hj
    unfold e
    rw [Nat.cast_sub (hl i hi), Nat.cast_sub (hl j hj)]
    ring
  intro F
  rw [sum_image hi]
  exact sum_congr rfl fun i hi => congrArg F (he i hi)

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem oriented_lag_tail {Γ : ℕ → RectifiableCurve (Pt 2)} {s : Ω → ℕ} {B D : ℝ}
    (hs : Measurable s) (hτ : |τ| = 1) (hD : 0 < D)
    (hl : ∀ ω, Pt.lon ((Γ (s ω)).toFun 0) ≤ A - q)
    (hu : ∀ ω, A + (n : ℝ) + q ≤ Pt.lon ((Γ (s ω)).toFun 1))
    (hlen : ∀ ω, (Γ (s ω)).length.toReal ≤ B) (hJ : J ⊆ Finset.range n) :
    (∑ i ∈ J, P.real {ω | D < dist (crossingPoint Pt.lon (Γ (s ω)) (A + i))
      (crossingPoint Pt.lon (Γ (s ω)) (A + i + τ * q))}) ≤ q * B / D := by
  rcases (abs_eq zero_le_one).mp hτ with rfl|rfl
  · simp only [one_mul]
    exact crossing_lag_tail hs Pt.continuous_lon hD
      (fun ω => (hl ω).trans (sub_le_self _ (Nat.cast_nonneg _))) hu hlen hJ
  have hh := crossing_lag_tail (P := P) hs Pt.continuous_lon hD hl
    (n := n) (q := q) (fun ω => by linarith only [hu ω, Nat.cast_nonneg (α := ℝ) q]) hlen hJ
  refine le_trans (le_of_eq (sum_congr rfl fun i _ => ?_)) hh
  have h₁ : A - q + (i : ℝ) + q = A + i := by ring
  have h₂ : A + (i : ℝ) + -1 * q = A - q + i := by ring
  rw [h₁, h₂]
  congr 1
  ext ω
  simp only [Set.mem_ofPred_eq, dist_comm]

end FPP3
