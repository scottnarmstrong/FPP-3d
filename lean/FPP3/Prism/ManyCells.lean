module

public import FPP3.Prism.Cell
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.Linarith

/-!
# Many good samples on every separated chain in a finite family

Joint independence of the noise in disjoint balls bounds the event that
a prescribed set of samples all have large fields. We take a union bound
over sets of indices and then over chains.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric Finset
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions ENNReal

namespace FPP3

variable {m n k : ℕ} {f : 𝓓((⊤ : Opens (Pt m)), ℝ)}
  {μ : Measure (WhiteNoiseConfig (Pt m))} {R p : ℝ}

theorem separated_cell_tail (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (ht : ∀ x : Pt m, μ.real (largeCell f R x) ≤ p)
    {X : Fin n → Pt m} (hX : Pairwise fun i j => 6 < dist (X i) (X j))
    (s : Finset (Fin n)) :
    μ.real (⋂ i ∈ s, largeCell f R (X i)) ≤ p ^ s.card := by
  let S := fun i => closedBall (X i) 3
  have hd : Pairwise fun i j => Disjoint (interior (S i)) (interior (S j)) := by
    intro i j h
    exact (closedBall_disjoint_closedBall (by linarith only [hX h] :
      3 + 3 < dist (X i) (X j))).mono interior_subset interior_subset
  have he := (iIndep_iff _ _).mp (iIndep_info hμ S hd) s
    (f := fun i => largeCell f R (X i)) (fun i _ => largeCell_regional hs R (X i))
  rw [measureReal_def, he, ENNReal.toReal_prod]
  exact (prod_le_prod₀ (fun _ _ => ENNReal.toReal_nonneg)
    (fun i _ => ht (X i))).trans_eq (prod_const _)

/-- The set of configurations for which k or more cells in one fixed chain are bad. -/
def manyLargeCells (f : 𝓓((⊤ : Opens (Pt m)), ℝ)) (R : ℝ) (X : Fin n → Pt m) (k : ℕ) :
    Set (WhiteNoiseConfig (Pt m)) :=
  ⋃ s ∈ Finset.univ.filter (fun s : Finset (Fin n) => k ≤ s.card),
    ⋂ i ∈ s, largeCell f R (X i)

theorem manyLargeCells_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (R : ℝ) (X : Fin n → Pt m) (k : ℕ) :
    MeasurableSet (manyLargeCells f R X k) :=
  MeasurableSet.biUnion (Finset.countable_toSet _)
    fun _ _ => MeasurableSet.biInter (Finset.countable_toSet _) fun _ _ =>
      largeCell_measurable hs _ _

theorem manyLargeCells_bound (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (ht : ∀ x : Pt m, μ.real (largeCell f R x) ≤ p)
    {X : Fin n → Pt m} (hX : Pairwise fun i j => 6 < dist (X i) (X j)) (k : ℕ) :
    μ.real (manyLargeCells f R X k) ≤ 2 ^ n * p ^ k := by
  let A := Finset.univ.filter (fun s : Finset (Fin n) => k ≤ s.card)
  refine (measureReal_biUnion_finset_le A
    (fun s => ⋂ i ∈ s, largeCell f R (X i))).trans ?_
  have hcard : (A.card : ℝ) ≤ 2 ^ n := by
    have hh := card_filter_le Finset.univ (fun s : Finset (Fin n) => k ≤ s.card)
    rw [card_univ, Fintype.card_finset, Fintype.card_fin] at hh
    exact_mod_cast hh
  calc
    _ ≤ ∑ _s ∈ A, p ^ k := sum_le_sum fun s h =>
      (separated_cell_tail hμ hs ht hX s).trans
        (pow_le_pow_of_le_one hp hp' (mem_filter.mp h).2)
    _ = A.card * p ^ k := by rw [sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right hcard (pow_nonneg hp _)

theorem good_cell_subset {X : Fin n → Pt m} {ν : WhiteNoiseConfig (Pt m)}
    (hk : k + k ≤ n) (hv : ν ∉ manyLargeCells f R X k) :
    ∃ s : Finset (Fin n), k ≤ s.card ∧ ∀ i ∈ s, ν ∉ largeCell f R (X i) := by
  classical
  let A := Finset.univ.filter (fun i => ν ∈ largeCell f R (X i))
  have hlt : A.card < k := by
    by_contra! h
    apply hv
    exact Set.mem_biUnion (mem_filter.mpr ⟨mem_univ A, h⟩)
      (mem_iInter₂.mpr fun i hi => (mem_filter.mp hi).2)
  refine ⟨Aᶜ, ?_, ?_⟩
  · rw [card_compl, Fintype.card_fin]
    omega
  intro i hi h
  exact mem_compl.mp hi (mem_filter.mpr ⟨mem_univ i, h⟩)

theorem cell_family_bound (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (ht : ∀ x : Pt m, μ.real (largeCell f R x) ≤ p)
    (T : Finset (Fin n → Pt m)) (hk : k + k ≤ n) :
    ∃ E : Set (WhiteNoiseConfig (Pt m)), MeasurableSet E ∧
      μ.real E ≤ T.card * (2 ^ n * p ^ k) ∧
      ∀ ν ∉ E, ∀ X ∈ T, (Pairwise fun i j => 6 < dist (X i) (X j)) →
        ∃ s : Finset (Fin n), k ≤ s.card ∧ ∀ i ∈ s, ν ∉ largeCell f R (X i) := by
  classical
  let A := T.filter (fun X => Pairwise fun i j => 6 < dist (X i) (X j))
  refine ⟨⋃ X ∈ A, manyLargeCells f R X k, ?_, ?_, ?_⟩
  · exact MeasurableSet.biUnion (Finset.countable_toSet _)
      fun _ _ => manyLargeCells_measurable hs _ _ _
  · refine (measureReal_biUnion_finset_le A (fun X => manyLargeCells f R X k)).trans ?_
    calc
      _ ≤ ∑ _X ∈ A, 2 ^ n * p ^ k :=
        sum_le_sum fun _ h => manyLargeCells_bound hμ hs hp hp' ht (mem_filter.mp h).2 k
      _ = A.card * (2 ^ n * p ^ k) := by rw [sum_const, nsmul_eq_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast card_filter_le T _)
        (by positivity)
  intro ν hν X hX hh
  exact good_cell_subset hk fun h => hν (Set.mem_biUnion (mem_filter.mpr ⟨hX, hh⟩) h)

end FPP3
