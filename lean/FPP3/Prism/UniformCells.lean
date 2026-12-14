module

public import FPP3.Prism.ManyCells
public import FPP3.Prism.ChainNet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A uniform field bound along chains in three dimensions

The same event works simultaneously for the uncountable family of all
separated chains with bounded steps in a deterministic ball. It is defined
by a finite family of codes and is measurable in the original noise.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open scoped Distributions

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}

/-- Every separated chain with 2k samples, starting in a ball of radius r
and taking steps at most L, has at least k good unit neighborhoods. -/
def ChainBound (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (L R r : ℝ) (k : ℕ)
    (ν : WhiteNoiseConfig (Pt 2)) : Prop :=
  ∀ X : Fin (2 * k) → Pt 2, (∀ i, i.val = 0 → ‖X i‖ ≤ r) →
    (∀ i j, i.val + 1 = j.val → dist (X i) (X j) ≤ L) →
    (Pairwise fun i j => 8 < dist (X i) (X j)) →
    ∃ s : Finset (Fin (2 * k)), k ≤ s.card ∧
      ∀ i ∈ s, ∀ z ∈ closedBall (X i) 1,
        |ν (IsotropicVariance.TestFunction.reflectTranslate f z)| ≤ R

theorem uniform_chain_bound (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) {L : ℝ} (hL : 0 ≤ L) :
    ∃ R : ℝ, 0 ≤ R ∧ ∀ {r : ℝ}, 1 ≤ r → ∀ k : ℕ,
    ∃ E : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet E ∧
      μ.real E ≤ (⌈3 * r⌉₊ : ℝ) ^ 3 * (1 / 2) ^ k ∧
      ∀ ν ∉ E, ChainBound f L R r k ν := by
  let N := ⌈3 * (L + 1)⌉₊ ^ 3
  have hn : 1 ≤ N := Nat.one_le_iff_ne_zero.mpr
    (pow_ne_zero _ (Nat.ceil_pos.mpr (by linarith)).ne')
  have hn' : 1 ≤ (N : ℝ) := by exact_mod_cast hn
  let p := (1 / 2) / ((N : ℝ) ^ 2 * 2 ^ 2)
  have hp : 0 < p := by unfold p; positivity
  have hp' : p ≤ 1 := div_le_one_of_le₀ (by nlinarith) (by positivity)
  have hpN : (N : ℝ) ^ 2 * 2 ^ 2 * p = 1 / 2 :=
    mul_div_cancel₀ _ (by positivity)
  obtain ⟨R, hR, ht⟩ := largeCell_tail hμ hs hp
  refine ⟨R, hR, ?_⟩
  intro r hr k
  obtain ⟨T, hT, hnet⟩ := exists_chain_net hr hL (2 * k)
  obtain ⟨E, hE, hprob, hall⟩ := cell_family_bound hμ hs hp.le hp' ht T
    (show k + k ≤ 2 * k by omega)
  refine ⟨E, hE, hprob.trans ?_, ?_⟩
  · have hc : (T.card : ℝ) ≤ (⌈3 * r⌉₊ : ℝ) ^ 3 * (N : ℝ) ^ (2 * k) := by
      exact_mod_cast hT
    refine (mul_le_mul_of_nonneg_right hc (by positivity)).trans_eq ?_
    rw [← hpN, mul_pow, mul_pow, pow_mul, pow_mul]
    ring
  intro ν hν X h0 hstep hsep
  obtain ⟨Y, hY, hnear⟩ := hnet X h0 hstep
  have hsep' : Pairwise fun i j => 6 < dist (Y i) (Y j) := by
    intro i j h
    have hh := dist_triangle (X i) (Y i) (X j)
    have hh' := dist_triangle (Y i) (Y j) (X j)
    rw [dist_comm (Y j)] at hh'
    linarith only [hh, hh', hnear i, hnear j, hsep h]
  obtain ⟨s, hc, hgood⟩ := hall ν hν Y hY hsep'
  refine ⟨s, hc, fun i hi z hz => le_of_not_gt fun h => ?_⟩
  apply hgood i hi
  exact ⟨z, closedBall_subset_closedBall' (by linarith only [hnear i] :
    1 + dist (X i) (Y i) ≤ 2) hz, h⟩

end FPP3
