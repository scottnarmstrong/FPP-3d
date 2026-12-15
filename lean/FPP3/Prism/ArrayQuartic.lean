module

public import FPP3.Prism.RegretRate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common variance multiplier for an entire array of signed regrets
-/

public section

open Real Finset Set
namespace FPP3

variable {ι : Type*} {F D : ι → ℝ → ℝ}
variable {I K J : Finset ℕ}
    {C R : ℕ → ℕ → ℕ → ℝ → ℝ}
    {A X Y : ℕ → ℕ → ℕ → ℝ}

theorem sum_derivative_at (V : Finset ι) {x : ℝ}
    (hd : ∀ i ∈ V, HasDerivAt (F i) (D i x) x) :
    HasDerivAt (fun t => ∑ i ∈ V, F i t) (∑ i ∈ V, D i x) x := by
  rw [show (fun t => ∑ i ∈ V, F i t) = (∑ i ∈ V, F i) by ext; simp]
  exact HasDerivAt.sum hd

theorem array_quartic (hc : ∀ i ∈ I, ∀ k ∈ K, ∀ j ∈ J, Continuous (C i k j) ∧
      ∀ t ∈ Ioo (0:ℝ) 1, HasDerivAt (C i k j) (R i k j t) t) :
    ∃ τ ∈ Ioo (0:ℝ) 1, (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, (C i k j 1 - C i k j 0)) =
      ∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, 4*τ^3*R i k j (1-τ^4) := by
  have hh (t) (ht : t ∈ Ioo (0:ℝ) 1) :
      HasDerivAt (fun t => ∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, C i k j t)
        (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, R i k j t) t := by
    refine sum_derivative_at I (F := fun i t => ∑ k ∈ K, ∑ j ∈ J, C i k j t)
      (D := fun i t => ∑ k ∈ K, ∑ j ∈ J, R i k j t) fun i hi => ?_
    refine sum_derivative_at K (F := fun k t => ∑ j ∈ J, C i k j t)
      (D := fun k t => ∑ j ∈ J, R i k j t) fun k hk => ?_
    exact sum_derivative_at J (F := C i k) (D := R i k) fun j hj =>
      (hc i hi k hk j hj).2 t ht
  have he : Continuous (fun t => ∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, C i k j t) :=
    continuous_finsetSum I fun i hi => continuous_finsetSum K fun k hk =>
      continuous_finsetSum J fun j hj => (hc i hi k hk j hj).1
  obtain ⟨τ,hτ,hh'⟩ := quartic_mean_value he (D := fun t => ∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, R i k j t) hh
  exact ⟨τ,hτ,by simpa only [Finset.sum_sub_distrib,← Finset.mul_sum] using hh'⟩

theorem array_absorb (hc : ∀ i ∈ I, ∀ k ∈ K, ∀ j ∈ J, Continuous (C i k j) ∧
      ∀ t ∈ Ioo (0:ℝ) 1, HasDerivAt (C i k j) (R i k j t) t)
    {Z : ℕ → ℕ → ℕ → ℝ → ℝ}
    (h : ∀ τ ∈ Ioo (0:ℝ) 1, ∀ i ∈ I, ∀ k ∈ K, ∀ j ∈ J,
      A i k j / 2 ≤ X i k j + 4*τ^3*R i k j (1-τ^4) + Y i k j + Z i k j (τ^4)) :
    ∃ ρ ∈ Ioo (0:ℝ) 1, (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, A i k j)/2 ≤
      (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, (C i k j 1 - C i k j 0 + X i k j)) +
      (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, Y i k j) + (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, Z i k j ρ) := by
  obtain ⟨τ,hτ,he⟩ := array_quartic hc
  refine ⟨τ^4,⟨pow_pos hτ.1 _,pow_lt_one₀ hτ.1.le hτ.2 (by decide)⟩,?_⟩
  have hh := Finset.sum_le_sum (s := I) fun i hi => Finset.sum_le_sum (s := K) fun k hk =>
    Finset.sum_le_sum (s := J) fun j hj => h τ hτ i hi k hk j hj
  simp only [Finset.sum_add_distrib,← Finset.sum_div] at hh ⊢
  rw [he,add_comm (∑ i ∈ I, ∑ k ∈ K, ∑ j ∈ J, 4*τ^3*R i k j (1-τ^4))]
  exact hh

end FPP3
