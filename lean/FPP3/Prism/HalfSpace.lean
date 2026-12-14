module

public import FPP3.Prism.CoarseCollision
public import FPP3.Prism.AlignedVisits
import Mathlib.Tactic.Linarith

/-!
# Measurable costs supported in a half-space

The cost of a deterministic path with unit clearance is measurable
from noise on that side. The two sides of the cutting plane are
independent even though their closed half-spaces share the boundary.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs
open scoped Distributions ENNReal

namespace FPP3

variable {m : ℕ} {f : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ}

theorem regional_pathCost (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (γ : RectifiableCurve (Pt m)) {S : Set (Pt m)}
    (hS : ∀ t ∈ Icc (0 : ℝ) 1, closedBall (γ.toFun t) 1 ⊆ S) :
    Measurable[regionInfo S] fun ν => pathCost (convolutionDensity f σ ν) γ := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt m)) := regionInfo S
  let A := fun t ν => convolutionDensity f σ ν (γ.clamped t)
  have hc' (ν) : Continuous (fun t => A t ν) :=
    hc.comp ((Infra.Example.continuous_convolution f hs ν).comp γ.continuous_clamped)
  have hm (t) : Measurable (A t) := by
    have hu := (Infra.Example.tsupport_reflectTranslate_subset f hs (γ.clamped t)).trans
      (hS _ (projIcc 0 1 zero_le_one t).property)
    exact hc.measurable.comp (regionInfo_eval hu)
  have h := measurable_uncurry_of_continuous_of_measurable hc' hm
  let B := fun ν t => ENNReal.ofReal (A t ν)
  have hb : Measurable (Function.uncurry B) := (h.comp measurable_swap).ennreal_ofReal
  have he (ν) : pathCost (convolutionDensity f σ ν) γ =
      (∫⁻ t, B ν t ∂γ.arcLengthMeasure).toReal := by
    refine congrArg ENNReal.toReal (lintegral_congr_ae ?_)
    filter_upwards [γ.ae_mem_Icc] with t ht
    unfold B A
    rw [γ.clamped_eq ht]
  simp_rw [he]
  exact hb.lintegral_prod_right.ennreal_toReal

theorem lon_abs_le_dist (x y : Pt 2) : |Pt.lon x - Pt.lon y| ≤ dist x y := by
  rw [dist_eq_norm]
  exact Profiles.abs_lon_le_norm (x - y)

theorem clearance_left {x : Pt 2} {t : ℝ} (h : Pt.lon x ≤ t - 2) :
    closedBall x 1 ⊆ planePast 1 t := by
  intro y hy
  have hh := (abs_le.mp ((lon_abs_le_dist y x).trans (mem_closedBall.mp hy))).2
  change 1 * Pt.lon y ≤ t
  linarith

theorem clearance_right {x : Pt 2} {t : ℝ} (h : t + 2 ≤ Pt.lon x) :
    closedBall x 1 ⊆ planePast (-1) (-t) := by
  intro y hy
  have hh := (abs_le.mp ((lon_abs_le_dist y x).trans (mem_closedBall.mp hy))).1
  change -1 * Pt.lon y ≤ -t
  linarith

theorem opposite_plane_interiors (t : ℝ) :
    Disjoint (interior (planePast 1 t)) (interior (planePast (-1) (-t))) := by
  refine Set.disjoint_left.mpr fun x hx hx' => ?_
  have h₁ : x ∈ planePast 1 t := interior_subset hx
  change 1 * Pt.lon x ≤ t at h₁
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx')
  let y := x - (r / 2) • (e₁ : Pt 2)
  have hy : y ∈ ball x r := by
    rw [mem_ball, dist_eq_norm]
    unfold y
    rw [sub_right_comm, sub_self, zero_sub, norm_neg, norm_smul, norm_e₁,
      Real.norm_eq_abs, abs_of_pos (half_pos hr), mul_one]
    exact half_lt_self hr
  have h₂ : -1 * (Pt.lon x - r / 2 * 1) ≤ -t := hball hy
  linarith

theorem plane_halves_indep {μ : Measure (WhiteNoiseConfig (Pt 2))}
    (hμ : IsWhiteNoise id μ) (t : ℝ) :
    Indep (crossingInfo 1 t 0) (crossingInfo (-1) t 0) μ := by
  unfold crossingInfo
  rw [one_mul, neg_one_mul, add_zero, add_zero]
  exact whiteNoise_regions_indep hμ (opposite_plane_interiors t)

end FPP3
