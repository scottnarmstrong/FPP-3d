module

public import FPP3.Growth.MeshTube
public import FPP3.Growth.OriginMoments
public import FPP3.Braids.BlockEnvelope
public import FPP3.Braids.CompactMinima
import Mathlib.Tactic.Linarith

/-!
# Common envelope control for finitely many time intervals
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {ρ R K δ ε : ℝ}

variable {I : Type} {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {C : I × Bool → RationalTrajectory → ℝ} {L : ℝ} {N : ℕ}

theorem envelope_prob (hρ : 0 < ρ) (hr : ρ ≤ 1) (hε : 0 < ε) (a b : ℚ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      (ν : Measure RationalField).real {X | ¬ LinearEnvelope X a b K} ≤ ε := by
  obtain ⟨m,hm⟩ := exists_nat_gt (b-a)
  obtain ⟨K,hK,hh⟩ := linear_envelope_tail hρ hr hε m
  refine ⟨K,hK,fun ν hν => le_trans (measureReal_mono ?_) (hh ν hν a)⟩
  exact fun _ hx hh => hx (hh.restrict le_rfl (by linarith))

theorem common_envelope [Finite I] (hρ : 0 < ρ) (hr : ρ ≤ 1) (hε : 0 < ε)
    (u v : I → ℚ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      (ν : Measure RationalField).real {X | ¬ ∀ i, LinearEnvelope X (u i) (v i) K} ≤ ε := by
  obtain ⟨a,ha⟩ := (Set.finite_range u).bddBelow
  obtain ⟨b,hb⟩ := (Set.finite_range v).bddAbove
  obtain ⟨K,hK,hh⟩ := envelope_prob hρ hr hε a b
  refine ⟨K,hK,fun ν hν => le_trans (measureReal_mono ?_) (hh ν hν)⟩
  exact fun _ hx hX => hx fun i => hX.restrict (ha (mem_range_self i)) (hb (mem_range_self i))

theorem pair_caps (hG : ∀ i, IsCompact (G i)) (hC : ∀ i, Continuous (C i)) :
    ∃ A : I × Bool → ℝ, ∀ i, ∀ w ∈ G i,
      C (i,false) w.1 ≤ A (i,false) ∧ C (i,true) w.2 ≤ A (i,true) := by
  choose L hL using fun i => ((hG i).image ((hC (i,false)).comp continuous_fst)).bddAbove
  choose R hR using fun i => ((hG i).image ((hC (i,true)).comp continuous_snd)).bddAbove
  exact ⟨fun i => if i.2 then R i.1 else L i.1,fun i w hw =>
    ⟨hL i (mem_image_of_mem _ hw),hR i (mem_image_of_mem _ hw)⟩⟩

theorem tube_separation {a b d e : ℚ} {w v w' v' : RationalTrajectory} {R' : ℝ}
    (hδ : 0 < δ) (hw : GraphSeparated δ a b d e w v)
    (hw' : w' ∈ meshTube a b N R δ w) (hv' : v' ∈ meshTube d e N R' δ v) :
    GraphSeparated (δ/3) a b d e w' v' := by
  intro l hl m hm
  rcases hw l hl m hm with ht|ht
  · exact Or.inl (by linarith)
  apply Or.inr
  have hh := dist_triangle (w l) (w' l) (v m)
  rw [dist_comm (w l) (w' l)] at hh
  linarith only [ht,hh,dist_triangle (w' l) (v' m) (v m),hw'.2.2 _ hl,hv'.2.2 _ hm]

end FPP3
