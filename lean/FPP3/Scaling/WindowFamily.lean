module

public import FPP3.Scaling.GridSandwich
public import FPP3.Braids.FamilyCompact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Compact sets in the real-time field topology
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

variable {ε : ℝ} {B η : ℕ → ℝ}

def windowFamily (B η : ℕ → ℝ) : Set RealField :=
  {X | ∀ n : ℕ, WindowControl X n (timeMesh n) (B n) (η n) (timeMesh n)}

theorem chord_window (z : RealChord) (hε : 0 < ε) :
    ∃ n : ℕ, timeMesh n < ε ∧ ∀ᶠ z' in 𝓝 z, InWindow n (timeMesh n) z' := by
  have ht := sub_pos.mpr z.property
  obtain ⟨n,he,hu,hl⟩ := ((timeMesh_tendsto.eventually (gt_mem_nhds hε)).and
    ((timeMesh_tendsto.eventually (gt_mem_nhds ht)).and
      (tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop ‖z.val‖)))).exists
  have h₁ : Continuous (fun z : RealChord => ‖z.val‖) := continuous_subtype_val.norm
  have h₂ : Continuous (fun z : RealChord => z.val.2.1 - z.val.1.1) :=
    continuous_subtype_val.snd.fst.sub continuous_subtype_val.fst.fst
  refine ⟨n,he,?_⟩
  filter_upwards [(h₁.continuousAt (x := z)).eventually (ge_mem_nhds hl),
    (h₂.continuousAt (x := z)).eventually (le_mem_nhds hu)] with w hw hw'
  exact ⟨hw,hw'⟩

theorem windowFamily_equicontinuous (B : ℕ → ℝ) (hη : ∀ n, 0 < η n) :
    Equicontinuous (ContinuousMap.toFun ∘ ((↑) : windowFamily B η → RealField)) := by
  intro z
  rw [Metric.equicontinuousAt_iff]
  intro ε hε
  obtain ⟨n,he,hh⟩ := chord_window z hε
  obtain ⟨δ,hδ,hd⟩ := Metric.eventually_nhds_iff.mp hh
  refine ⟨min δ (η n),lt_min hδ (hη n),?_⟩
  intro w hw S
  obtain ⟨h₁,h₂⟩ := lt_min_iff.mp hw
  have h₃ := hd h₁
  have h₄ := hh.self_of_nhds
  rw [Real.dist_eq]
  refine (abs_le.mpr ⟨?_,?_⟩).trans_lt he
  · rw [← neg_le_neg_iff,neg_sub,neg_neg]
    exact (S.property n _ h₃).2 _ h₄ h₂.le
  exact (S.property n _ h₄).2 _ h₃ ((dist_comm _ _).le.trans h₂.le)

theorem windowFamily_compact (B : ℕ → ℝ) (hη : ∀ n, 0 < η n) :
    IsCompact (closure (windowFamily B η)) := by
  have hc : ⋃₀ {A : Set RealChord | IsCompact A} = univ :=
    eq_univ_iff_forall.mpr fun w => mem_sUnion_of_mem (mem_singleton w) isCompact_singleton
  let : T2Space (UniformOnFun RealChord ℝ {A | IsCompact A}) :=
    UniformOnFun.t2Space_of_covering hc
  refine ArzelaAscoli.isCompact_closure_of_isClosedEmbedding
    (F := ContinuousMap.toFun) (𝔖 := {A : Set RealChord | IsCompact A})
    (fun _ hA => hA) ContinuousMap.isUniformEmbedding_toUniformOnFunIsCompact.isClosedEmbedding
    (fun A _ => (windowFamily_equicontinuous B hη).equicontinuousOn A) ?_
  intro _ _ z _
  obtain ⟨n,_,hn⟩ := chord_window z zero_lt_one
  exact ⟨Icc (-B n) (B n),isCompact_Icc,
    fun X hX => abs_le.mp (hX n _ hn.self_of_nhds).1⟩

end FPP3
