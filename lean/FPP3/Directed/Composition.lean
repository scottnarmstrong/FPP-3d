module

public import FPP3.Directed.BoundedSplit
public import FPP3.Directed.RealEnvelope
public import FPP3.Braids.DirectedCompose
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exact composition at every real splitting time
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

/-- The uniform coercive bound keeps the minimizing positions compact
while all three times approach their real values. -/
theorem real_composes (h : RationalComposes (restrictTimes X))
    (hw : GlobalEnvelope (restrictTimes X)) : CostComposes (realCost X) := by
  intro s t u hst htu x y
  obtain ⟨l,hl⟩ := rational_times s
  obtain ⟨m,hm⟩ := rational_times t
  obtain ⟨n,hn⟩ := rational_times u
  obtain ⟨p,_,hp⟩ := exists_rat_btwn (sub_lt_self s zero_lt_one)
  obtain ⟨q,hq,_⟩ := exists_rat_btwn (lt_add_one u)
  obtain ⟨K,hK,he⟩ := hw p q
  let R := geodesicRadius K (max ‖x‖ ‖y‖) ((q:ℝ)-p)
  have hc : ∀ᶠ j in atTop,
      (∀ z, realCost X (l j) (n j) x y ≤ realCost X (l j) (m j) x z +
        realCost X (m j) (n j) z y) ∧
      ∃ z, z ∈ closedBall (0:BraidSpace) R ∧ realCost X (l j) (n j) x y =
        realCost X (l j) (m j) x z + realCost X (m j) (n j) z y := by
    filter_upwards [hl.eventually (le_mem_nhds hp),hl.eventually_lt hm hst,
      hm.eventually_lt hn htu,hn.eventually (ge_mem_nhds hq)] with j h₁ h₂ h₃ h₄
    simp only [mem_closedBall,dist_zero_right]
    exact rational_bounded_split X h hK he (by exact_mod_cast h₁) (by exact_mod_cast h₂)
      (by exact_mod_cast h₃) (by exact_mod_cast h₄) x y
  have hx : Tendsto (fun _ : ℕ => x) atTop (𝓝 x) := tendsto_const_nhds
  have hy : Tendsto (fun _ : ℕ => y) atTop (𝓝 y) := tendsto_const_nhds
  have hu := realCost_tendsto X (hst.trans htu) hl hn hx hy
  constructor
  · intro z
    have hz : Tendsto (fun _ : ℕ => z) atTop (𝓝 z) := tendsto_const_nhds
    refine le_of_tendsto_of_tendsto hu ((realCost_tendsto X hst hl hm hx hz).add
      (realCost_tendsto X htu hm hn hz hy)) (hc.mono fun _ h => h.1 z)
  obtain ⟨J,hJ⟩ := eventually_atTop.mp hc
  let φ (j) := j + J
  have hφ : Tendsto φ atTop atTop := tendsto_atTop_mono (fun _ => Nat.le_add_right _ _) tendsto_id
  choose z hz hz' using fun j => (hJ (φ j) (Nat.le_add_left _ _)).2
  obtain ⟨w,_,τ,hτ,ht⟩ := (isCompact_closedBall _ _).tendsto_subseq hz
  have hψ := hφ.comp hτ.tendsto_atTop
  have h₁ := realCost_tendsto X hst (hl.comp hψ) (hm.comp hψ) hx ht
  have h₂ := realCost_tendsto X htu (hm.comp hψ) (hn.comp hψ) ht hy
  exact ⟨w,tendsto_nhds_unique (hu.comp hψ) ((h₁.add h₂).congr fun j => (hz' (τ j)).symm)⟩

end FPP3
