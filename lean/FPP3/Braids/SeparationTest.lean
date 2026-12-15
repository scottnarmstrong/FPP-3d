module

public import FPP3.Braids.MeasuredSeparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equivalence of the compact tests and the universal path statements
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}


theorem FreeNear.near_test (h : FreeNear X ℓ p K w) (hX : RegularField X)
    (hu : UnitEnvelope X C) (hℓ : 1 ≤ ℓ) :
    ∃ z, RegularTrack 0 1 z ∧ NearTest X ℓ p K z ∧ (Icc (0:ℚ) 1).EqOn w z := by
  have ht := (freeNear_iff_action hX.1 hu hℓ).mp h
  have he : (Icc (0:ℚ) 1).EqOn w ((Icc 0 1).indicator w) :=
    fun _ hi => (Set.indicator_of_mem hi w).symm
  exact ⟨_,action_regularTrack hX.2.1 zero_le_one ht,
    (freeNear_iff_action hX.1 hu hℓ).mp (h.eqOn he),he⟩

theorem trackGraph_eqOn (he : (Icc a b).EqOn w w') :
    trackGraph a b w = trackGraph a b w' := by
  unfold trackGraph
  exact congrArg closure (Set.image_congr fun _ hi => Prod.ext rfl (he hi))

theorem measuredSeparation_iff (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (hs : s ∈ Icc (0:ℚ) 1) :
    X ∈ measuredSeparation ℓ p q K s ↔ SeparateUntil X ℓ p q K s := by
  rw [measuredSeparation,mem_iUnion]
  constructor
  · rintro ⟨n,w,w',_,_,hp,hq,hd⟩
    exact ⟨w,w',(freeNear_iff_action hX.1 hu hℓ).mpr hp,
      (freeNear_iff_action hX.1 hu hℓ).mpr hq,hd.disjoint (dyadicSize_pos n)⟩
  rintro ⟨w,w',hp,hq,hd⟩
  obtain ⟨z,hz,h₁,he⟩ := hp.near_test hX hu hℓ
  obtain ⟨z',hz',h₂,he'⟩ := hq.near_test hX hu hℓ
  have hsub : Icc (0:ℚ) s ⊆ Icc 0 1 := Icc_subset_Icc le_rfl hs.2
  rw [trackGraph_eqOn (he.mono hsub),trackGraph_eqOn (he'.mono hsub)] at hd
  obtain ⟨m,hm⟩ := hz.window
  obtain ⟨k,hk⟩ := hz'.window
  have ha : TracksIn 0 s (max (m:ℝ) (k:ℝ)) z :=
    fun i _ => (pathWindow_norm hm i).trans (le_max_left _ _)
  have hb : TracksIn 0 s (max (m:ℝ) (k:ℝ)) z' :=
    fun i _ => (pathWindow_norm hk i).trans (le_max_right _ _)
  obtain ⟨δ,hδ,hh⟩ := disjoint_graph_gap hs.1 hs.1 ha hb hd
  obtain ⟨n,hn⟩ := (dyadicSize_tendsto.eventually (gt_mem_nhds hδ)).exists
  exact ⟨n,z,z',hz,hz',h₁,h₂,hh.mono (le_of_lt hn)⟩

theorem measuredOutlier_iff (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (hs : s ∈ Icc (0:ℚ) 1) :
    X ∉ measuredOutlier ℓ p K s z R ↔
      ∀ w, FreeNear X ℓ p K w → dist (w s) z ≤ R := by
  rw [measuredOutlier,mem_iUnion]
  constructor
  · intro hn w hw
    by_contra! h
    obtain ⟨w',hr,ht,he⟩ := hw.near_test hX hu hℓ
    rw [he hs] at h
    obtain ⟨n,hn'⟩ := (dyadicSize_tendsto.eventually (gt_mem_nhds (sub_pos.mpr h))).exists
    exact hn ⟨n,w',hr,ht,by rw [add_comm]; exact (le_sub_iff_add_le.mp (le_of_lt hn'))⟩
  rintro h ⟨n,w,_,hw,ht⟩
  exact (not_le_of_gt (lt_add_of_pos_right R (dyadicSize_pos n)))
    (ht.trans (h w ((freeNear_iff_action hX.1 hu hℓ).mpr hw)))

end FPP3
