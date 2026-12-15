module

public import FPP3.Braids.CrossedPrefixes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Opposite strict prefixes have disjoint closed space-time graphs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}


theorem trackGraph_time (h : (t,x) ∈ trackGraph a b w) : t ∈ Icc (a:ℝ) (b:ℝ) := by
  have he : trackGraph a b w ⊆ Prod.fst ⁻¹' Icc (a:ℝ) (b:ℝ) := by
    refine closure_minimal ?_ (isClosed_Icc.preimage continuous_fst)
    rintro _ ⟨i,hi,rfl⟩
    change (i:ℝ) ∈ Icc (a:ℝ) (b:ℝ)
    exact ⟨by exact_mod_cast hi.1,by exact_mod_cast hi.2⟩
  exact he h

theorem trackGraph_positive (h : (t,x) ∈ trackGraph 0 c w) (ht : 0 < t) (hη : 0 < η) :
    ∃ a : ℚ, a ≤ c ∧ t/2 ≤ (a:ℝ) ∧ |t-a| ≤ η/2 ∧ dist x (w a) ≤ η/2 ∧
      ‖w a‖ ≤ ‖x‖+1 := by
  have he : 0 < min (t/2) (min (η/2) 1) := by positivity
  obtain ⟨_,⟨a,ha,rfl⟩,hd⟩ := Metric.mem_closure_iff.mp h _ he
  rw [Prod.dist_eq,Real.dist_eq] at hd
  obtain ⟨hh,hx⟩ := max_lt_iff.mp hd
  obtain ⟨hu,hu'⟩ := lt_min_iff.mp hh
  obtain ⟨hl,hl'⟩ := lt_min_iff.mp (lt_min_iff.mp hx).2
  refine ⟨a,ha.2,?_,(lt_min_iff.mp hu').1.le,hl.le,?_⟩
  · linarith only [(abs_lt.mp hu).2]
  · have hh' := norm_sub_norm_le (w a) x
    rw [← dist_eq_norm,dist_comm] at hh'
    linarith only [hh',hl']

theorem strict_prefixes (hw : Arrives X ℓ p c y w) (hz : Arrives X ℓ q c z w')
    (hX : RegularField X) (hℓ : 0 ≤ ℓ) (hc : 0 ≤ c)
    (hd : entranceDelay X ℓ p q c y < entranceDelay X ℓ p q c z) :
    Disjoint (trackGraph 0 c w) (trackGraph 0 c w') := by
  refine disjoint_left.mpr ?_
  rintro ⟨t,x⟩ ht ht'
  have hp := (trackGraph_time ht).1
  rw [Rat.cast_zero] at hp
  rcases hp.eq_or_lt with he|he
  · have ht₀ : t = ((0:ℚ):ℝ) := he.symm.trans Rat.cast_zero.symm
    rw [ht₀] at ht ht'
    have h₁ := trackGraph_unique hX.2.1 hc hw.2 (trackGraph_mem (left_mem_Icc.mpr hc) w) ht
    have h₂ := trackGraph_unique hX.2.1 hc hz.2 (trackGraph_mem (left_mem_Icc.mpr hc) w') ht'
    have h₃ := hw.delay_le hX.1 hX.2.1 hℓ q le_rfl hc
    have h₄ := hz.delay_ge hX.1 hX.2.1 hℓ p le_rfl hc
    rw [h₁] at h₃
    rw [h₂] at h₄
    exact hd.not_ge (h₄.trans h₃)
  let ε := (entranceDelay X ℓ p q c z - entranceDelay X ℓ p q c y)/4
  have hε : 0 < ε := div_pos (sub_pos.mpr hd) (by norm_num)
  let B := ‖w 0‖ + ‖w' 0‖ + (‖x‖+1)
  obtain ⟨η,hη,hm⟩ := rational_modulus hX.2.1 hX.1 (hX.2.2 0 c) B (half_pos he) hε
  obtain ⟨a,ha,h₁,h₂,h₃,h₄⟩ := trackGraph_positive ht he hη
  obtain ⟨b,hb,h₅,h₆,h₇,h₈⟩ := trackGraph_positive ht' he hη
  have hu : |(a:ℝ)-b| ≤ η := by
    rw [abs_le]
    constructor <;> linarith only [(abs_le.mp h₂).1,(abs_le.mp h₂).2,
      (abs_le.mp h₆).1,(abs_le.mp h₆).2]
  have hv : dist (w a) (w' b) ≤ η := by
    rw [dist_comm] at h₃
    linarith only [h₃,h₇,dist_triangle (w a) x (w' b)]
  have hs : ‖x‖+1 ≤ B := le_add_of_nonneg_left (by positivity)
  have hg := prefix_gap_small hw hz hX.1 hX.2.1 hℓ hm (half_pos he) hη h₁ h₅ ha hb hu
    (by unfold B; linarith [norm_nonneg (w' 0),norm_nonneg x]) (h₄.trans hs)
    (by unfold B; linarith [norm_nonneg (w 0),norm_nonneg x]) (h₈.trans hs) hv
  unfold ε at hg
  linarith only [hd,hg]

end FPP3
