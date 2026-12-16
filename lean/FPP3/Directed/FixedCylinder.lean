module

public import FPP3.Directed.InteriorLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A cost gap for an entire cylinder, uniformly over interior cuts
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

variable {η r : ℝ}

theorem cylinderGap_mono (hη : η ∈ Ioo (0:ℝ) (1/2)) (s : ℝ) :
    Antitone (CylinderGap hη s) :=
  fun _ _ hab _ h w hw => hab.trans_lt (h w (closedBall_subset_closedBall hab hw))

theorem cylinderGap_of_pos (hη : η ∈ Ioo (0:ℝ) (1/2))
    (h : 0 < interiorLoss hη X (s,0)) :
    ∃ k : ℕ, X ∈ CylinderGap hη s (timeMesh k) := by
  obtain ⟨r,hr,h₀⟩ := exists_between h
  have hc : Continuous (interiorLoss hη X) :=
    (interiorLoss_continuous hη).comp (continuous_const.prodMk continuous_id)
  obtain ⟨δ,hδ,hh⟩ := Metric.mem_nhds_iff.mp
    ((hc.tendsto (s,0)).eventually (lt_mem_nhds h₀))
  obtain ⟨k,hk⟩ := (timeMesh_tendsto.eventually (gt_mem_nhds (lt_min hr hδ))).exists
  obtain ⟨h₁,h₂⟩ := lt_min_iff.mp hk
  exact ⟨k,fun w hw => h₁.trans (hh (closedBall_subset_ball h₂ hw))⟩

theorem SpaceTimeLimits.fixed_cylinder (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hη : η ∈ Ioo (0:ℝ) (1/2)) (hs : s ∈ Icc η (1-η)) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop,
      ENNReal.ofReal r ≤ (V n : Measure RealField) (CylinderGap hη s r) := by
  apply h.open_lower _ (cylinderGap_open hη s) (cylinderGap_mono hη s)
  intro Q hQ
  have ht : 0 < 1-s := by linarith only [hη.1,hs.2]
  obtain ⟨r,hr,hp⟩ := (h.directed hK hQ).detour (h.profile hQ)
    hc₀ hc₁ hβ (hη.1.trans_le hs.1) ht
  by_contra! hbad
  have he (k : ℕ) : ∀ᵐ X ∂(Q : Measure RealField), X ∉ CylinderGap hη s (timeMesh k) := by
    refine ae_iff.mpr ?_
    simpa only [not_not,Set.ofPred_mem_eq] using
      (nonpos_iff_eq_zero.mp (hbad _ (timeMesh_pos k)))
  apply hp.ne'
  apply measure_eq_zero_iff_ae_notMem.mpr
  filter_upwards [ae_all_iff.mpr he] with X hn hx
  have hg : 0 < interiorLoss hη X (s,0) := by
    rw [interiorLoss_eq hη hs]
    exact hr.trans (hx _ (by simpa only [norm_zero] using hr.le))
  obtain ⟨k,hk⟩ := cylinderGap_of_pos hη hg
  exact hn k hk

theorem cylinderGap_near (hη : η ∈ Ioo (0:ℝ) (1/2))
    (he : dist s u + r ≤ R) : CylinderGap hη u R ⊆ CylinderGap hη s r := by
  intro X hx w hw
  have hi : dist (s,(0:BraidSpace)) (u,0) = dist s u := by
    rw [Prod.dist_eq,dist_self,max_eq_left dist_nonneg]
  have hw' : w ∈ closedBall (u,(0:BraidSpace)) R := by
    rw [mem_closedBall]
    refine (dist_triangle w (s,0) (u,0)).trans ?_
    rw [hi,add_comm]
    exact (add_le_add le_rfl (mem_closedBall.mp hw)).trans he
  exact lt_of_le_of_lt ((le_add_of_nonneg_left dist_nonneg).trans he) (hx _ hw')

end FPP3
