module

public import FPP3.Scaling.GridControl
public import FPP3.Scaling.GridAccess
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Bounding a real trip from both sides with grid trips
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {S : TimePoint → TimePoint → ℝ} {X : RationalField} {α B η ε : ℝ} {z z' : RealChord}

def InWindow (R : ℕ) (α : ℝ) (z : RealChord) : Prop :=
  ‖z.val‖ ≤ (R:ℝ) ∧ α ≤ z.val.2.1 - z.val.1.1

def WindowControl (F : RealChord → ℝ) (R : ℕ) (α B η ε : ℝ) : Prop :=
  ∀ z, InWindow R α z → |F z| ≤ B ∧
    ∀ z', InWindow R α z' → dist z z' ≤ η → F z - F z' ≤ ε

/-- All time comparisons stay in a slightly larger window than the one
on which continuity is sought. -/
theorem nearby_grid_pair {i j : ScaleSite R k} (h₁ : 7*timeMesh k ≤ 1) (h₂ : 14*timeMesh k ≤ α)
    (hz : InWindow R (2*α) z)
    (hi : dist z.val.1 (gridNode i) ≤ 7*timeMesh k)
    (hj : dist z.val.2 (gridNode j) ≤ 7*timeMesh k) : GridPair α i j := by
  obtain ⟨hl,hu⟩ := hz
  rw [Prod.norm_def,max_le_iff] at hl
  have hn {p q : TimePoint} (hp : ‖p‖ ≤ (R:ℝ)) (hq : dist p q ≤ 7*timeMesh k) :
      ‖q‖ ≤ (R:ℝ)+1 := by
    have hh := norm_sub_norm_le q p
    rw [← dist_eq_norm,dist_comm] at hh
    linarith only [hh,hp,hq,h₁]
  refine ⟨hn hl.1 hi,hn hl.2 hj,?_⟩
  rw [gridNode,Prod.dist_eq,max_le_iff,Real.dist_eq] at hi hj
  have ht := (abs_le.mp hi.1).1
  have ht' := (abs_le.mp hj.1).2
  linarith only [ht,ht',h₂,hu]

def NearTrip (z : RealChord) (i j : ScaleSite R k) : Prop :=
  dist z.val.1 (gridNode i) ≤ 7*timeMesh k ∧ dist z.val.2 (gridNode j) ≤ 7*timeMesh k

theorem grid_sandwich (hc : ChordTriangle S) (hg : GridAccess S R k ε)
    (hz : InWindow R (2*α) z) :
    (∃ i j : ScaleSite R k, NearTrip z i j ∧ S z.val.1 z.val.2 ≤ S (gridNode i) (gridNode j) + 2*ε) ∧
    ∃ i j : ScaleSite R k, NearTrip z i j ∧ S (gridNode i) (gridNode j) ≤ S z.val.1 z.val.2 + 2*ε := by
  have hl := hz.1
  rw [Prod.norm_def,max_le_iff] at hl
  obtain ⟨⟨i,hi,hu⟩,⟨i',hi',hu'⟩⟩ := hg _ hl.1
  obtain ⟨⟨j,hj,hv⟩,⟨j',hj',hv'⟩⟩ := hg _ hl.2
  refine ⟨⟨i,j',⟨hi,hj'⟩,?_⟩,⟨i',j,⟨hi',hj⟩,?_⟩⟩
  · linarith only [hu,hv',hc.1 z.val.1 (gridNode i) z.val.2,
      hc.1 (gridNode i) (gridNode j') z.val.2]
  · linarith only [hu',hv,hc.1 (gridNode i') z.val.1 (gridNode j),
      hc.1 z.val.1 z.val.2 (gridNode j)]

theorem grid_nearby {u v i j : ScaleSite R k} (hi : NearTrip z i j) (hu : NearTrip z' u v)
    (he : 14*timeMesh k ≤ η/2) (hz : dist z z' ≤ η/2) :
    dist (gridNode u) (gridNode i) ≤ η ∧ dist (gridNode v) (gridNode j) ≤ η := by
  change dist z.val z'.val ≤ η/2 at hz
  rw [Prod.dist_eq,max_le_iff] at hz
  have hd {p q x y : TimePoint} (hx : dist p x ≤ 7*timeMesh k)
      (hy : dist q y ≤ 7*timeMesh k) (hm : dist p q ≤ η/2) : dist y x ≤ η := by
    rw [dist_comm]
    have ht := dist_triangle4 x p q y
    rw [dist_comm x p] at ht
    linarith only [ht,hx,hy,hm,he]
  exact ⟨hd hi.1 hu.1 hz.1,hd hi.2 hu.2 hz.2⟩

end FPP3
