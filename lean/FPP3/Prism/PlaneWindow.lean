module

public import FPP3.Prism.GridNeighborhood
public import FPP3.Prism.HitCollision
public import IsotropicVariance.Paper.Defs.Restricted
import Mathlib.Tactic.Linarith

/-!
# Windows about oriented planes

Orient the window by τ = ±1. The recorded crossing itself is always
the first visit in the original parametrization.
-/

@[expose] public section

open MeasureTheory TopologicalSpace IsotropicVariance IsotropicVariance.Paper
open IsotropicVariance.Paper.Proofs Set Metric

namespace FPP3

/-- All noise on the observed side of an oriented plane. -/
def planePast (τ u : ℝ) : Set (Pt 2) := {x | τ * Pt.lon x ≤ u}

def planeWindow (τ u r : ℝ) : Set (Pt 2) :=
  {x | u - 3 * r ≤ τ * Pt.lon x ∧ τ * Pt.lon x ≤ u + 3 * r}

noncomputable def crossingCode (M : ℕ) (s t : ℝ) (γ : RectifiableCurve (Pt 2)) : Grid M :=
  gridCode M s (crossingPoint Pt.lon γ t)

theorem planePast_mono {τ u v : ℝ} (h : u ≤ v) : planePast τ u ⊆ planePast τ v :=
  fun _ hx => le_trans hx h

theorem planeWindow_disjoint (τ u : ℝ) {r : ℝ} (hr : 0 < r) :
    Disjoint (interior (planePast τ (u - 4 * r))) (interior (planeWindow τ u r)) := by
  refine Disjoint.mono interior_subset interior_subset (Set.disjoint_left.mpr ?_)
  intro x hx hx'
  change τ * Pt.lon x ≤ u - 4 * r at hx
  have hh : u - 3 * r ≤ τ * Pt.lon x := hx'.1
  linarith

theorem planeWindow_past {τ u v r : ℝ} (h : u + 7 * r ≤ v) (hr : 0 < r) :
    planePast τ (u - 4 * r) ∪ planeWindow τ u r ⊆ planePast τ (v - 4 * r) := by
  rintro x (hx|hx)
  · exact planePast_mono (by linarith : u - 4 * r ≤ v - 4 * r) hx
  exact le_trans hx.2 (by linarith : u + 3 * r ≤ v - 4 * r)

theorem planeWindow_contains {τ t r : ℝ} (hτ : |τ| = 1) {z : Pt 2} (hz : Pt.lon z = t) :
    closedBall z (3 * r) ⊆ planeWindow τ (τ * t) r := by
  intro x hx
  have hh : |Pt.lon x - Pt.lon z| ≤ dist x z := by
    rw [dist_eq_norm]
    exact Profiles.abs_lon_le_norm (x - z)
  have he : |τ * Pt.lon x - τ * t| ≤ 3 * r := by
    rw [← hz, ← mul_sub, abs_mul, hτ, one_mul]
    exact hh.trans (mem_closedBall.mp hx)
  constructor <;> linarith only [abs_le.mp he]

variable {Ω : Type*} [MeasurableSpace Ω]

theorem crossingCode_measurable {s : Ω → ℕ} (hs : Measurable s)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (M : ℕ) (u t : ℝ) (g : Grid M) :
    MeasurableSet {ω | crossingCode M u t (Γ (s ω)) = g} := by
  classical
  exact hs (Set.to_countable {j | crossingCode M u t (Γ j) = g}).measurableSet

theorem crossing_point_bound {γ : RectifiableCurve (Pt 2)} {y : Pt 2} {t K : ℝ}
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y) (ht : t ∈ Icc 0 (Pt.lon y))
    (hK : γ.length.toReal ≤ K) : ‖crossingPoint Pt.lon γ t‖ ≤ K := by
  have ht' : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact ht
  have hh := path_point_le_length γ (depth_visits Pt.continuous_lon ht').1
  rw [h0, dist_zero_right] at hh
  exact hh.trans hK

theorem crossing_hits_center {γ : RectifiableCurve (Pt 2)} {y : Pt 2} {M : ℕ}
    {ρ : Pt 2 → ℝ} {ε r t : ℝ} (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hr : 0 < r) (hK : γ.length.toReal ≤ r / 4 * M)
    (hγ : NearCurve ρ ε γ) :
    Hits ρ ε y (gridCenter (r / 4) t (crossingCode M (r / 4) t γ)) (r / 2) := by
  have ht' : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact ht
  have hx := depth_visits Pt.continuous_lon ht'
  refine ⟨γ, h0, h1, hγ, _, hx.1, ?_⟩
  have hh := grid_distance (by positivity : 0 < r / 4) (crossing_point_bound h0 h1 ht hK)
  rw [hx.2.2.1, show 2 * (r / 4) = r / 2 by ring] at hh
  exact hh

end FPP3
