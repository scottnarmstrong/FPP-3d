module

public import FPP3.Prism.PriceCuts
import Mathlib.Tactic.Linarith

/-!
# Measurable events for joining initial and terminal pieces

The witnesses are deterministic paths from a countable list. It suffices
to know whether one of these paths has a suitably located endpoint and
low cost under the observed noise.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

def cheapPieces (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (s : ℝ) (p : Pt 2) (D r : ℝ) :
    Set (WhiteNoiseConfig (Pt 2)) :=
  {ν | ∃ j, dist ((Γ j).toFun s) p ≤ D ∧ pathCost (convolutionDensity f σ ν) (Γ j) ≤ r}

theorem cheapPieces_regional (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    {Γ : ℕ → RectifiableCurve (Pt 2)} {S : Set (Pt 2)}
    (hΓ : ∀ j, WithinNoise S (Γ j)) (s : ℝ) (p : Pt 2) (D r : ℝ) :
    MeasurableSet[regionInfo S] (cheapPieces f σ Γ s p D r) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  let A (j : ℕ) := {ν | pathCost (convolutionDensity f σ ν) (Γ j) ≤ r}
  let I := {j | dist ((Γ j).toFun s) p ≤ D}
  have he : cheapPieces f σ Γ s p D r = ⋃ j ∈ I, A j := by
    ext ν
    simp only [Set.mem_iUnion, A, I, cheapPieces, Set.mem_ofPred_eq, exists_prop]
  rw [he]
  exact MeasurableSet.biUnion I.to_countable fun j _ =>
    measurableSet_le (regional_pathCost hs hc _ (hΓ j)) measurable_const

theorem cheapPieces_join (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (hb : ∀ z, σ z ≤ b) (hb' : 0 ≤ b)
    {Γ Λ : ℕ → RectifiableCurve (Pt 2)} {x y p : Pt 2} {D l r : ℝ}
    (h0 : ∀ j, (Γ j).toFun 0 = x) (h1 : ∀ j, (Λ j).toFun 1 = y)
    {ν : WhiteNoiseConfig (Pt 2)}
    (hl : ν ∈ cheapPieces f σ Γ 1 p D l) (hr : ν ∈ cheapPieces f σ Λ 0 p D r) :
    passageTime (convolutionDensity f σ ν) x y ≤ l + b * (2 * D) + r := by
  obtain ⟨i, hi, hli⟩ := hl
  obtain ⟨j, hj, hrj⟩ := hr
  have hm : Measurable (convolutionDensity f σ ν) :=
    (hc.comp (Infra.Example.continuous_convolution f hs ν)).measurable
  have hh : dist ((Γ i).toFun 1) ((Λ j).toFun 0) ≤ 2 * D := by
    rw [dist_comm] at hj
    exact (dist_triangle _ p _).trans ((add_le_add hi hj).trans_eq (two_mul _).symm)
  exact (passageTime_join hm (fun _ => hb _) hb' _ _ (h0 i) (h1 j)).trans
    (add_le_add (add_le_add hli (mul_le_mul_of_nonneg_left hh hb')) hrj)

theorem crossing_near_center {y : Pt 2} {t u : ℝ} {M : ℕ} {γ : RectifiableCurve (Pt 2)}
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y) (ht : t ∈ Icc 0 (Pt.lon y))
    (hu : 0 < u) (hM : γ.length.toReal ≤ u * M) :
    dist (crossingPoint Pt.lon γ t) (gridCenter u t (crossingCode M u t γ)) ≤ 2 * u := by
  have ht' : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact ht
  have hh := grid_distance hu (crossing_point_bound h0 h1 ht hM)
  rw [(depth_visits Pt.continuous_lon ht').2.2.1] at hh
  exact hh

end FPP3
