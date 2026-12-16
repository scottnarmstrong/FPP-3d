module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowSpatialRegion
public import FPP3.Braids.RegionalCost
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local measurable versions for region-confined paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

def SlowGridClearance (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (S : Set (Pt 2)) (E : Set BraidSpace)
    (B H : ℝ) (s t : ℚ) (N : ℕ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ k < N, SlowStepClearance L M j S E B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) ρ

theorem SlowGridClearance.link (h : SlowGridClearance L M j S E B H s t N ρ)
    (hw : w ∈ pathWindow (Icc s t) E B H) (hst : s < t) (hk : k < N) :
    PriceClearance S ρ (slowPoint L M j (uniformTimes s t N k) (w (uniformTimes s t N k)))
      (slowPoint L M j (uniformTimes s t N (k+1)) (w (uniformTimes s t N (k+1)))) := by
  have hN := Nat.zero_lt_of_lt hk
  have hl := uniformTimes_mem hst hN hk.le
  have hr := uniformTimes_mem hst hN hk
  refine h k hk _ (hw.2.1 _ hl) (pathWindow_norm hw _) _ ?_
  rw [← uniformTimes_real_step s t N k]
  exact pathWindow_modulus hw hl hr (uniformTimes_strict hst hN (Nat.lt_succ_self _))

theorem slow_grid_failure_bound [IsFiniteMeasure μ] (hN : 0 < N)
    (h : ∀ k : ℕ, μ.real {ω | ¬ SlowStepClearance L M j S E B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) (convolutionDensity f σ ω)} ≤ D/(N:ℝ)^2) :
    μ.real {ω | ¬ SlowGridClearance L M j S E B H s t N (convolutionDensity f σ ω)} ≤ D/N := by
  let A (k : ℕ) := {ω | ¬ SlowStepClearance L M j S E B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) (convolutionDensity f σ ω)}
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  refine (finite_failure_union (P := μ) (A := fun k : Fin N => A k) ?_ (fun k => h k)).trans_eq ?_
  · intro ω hω
    by_contra he
    apply hω
    intro k hk
    by_contra hh
    exact he (mem_iUnion.mpr ⟨⟨k,hk⟩,hh⟩)
  · rw [Fintype.card_fin]
    field_simp

theorem slow_regional_grid_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hst : s < t) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∀ E : Set BraidSpace, μ.real {ω | ¬ SlowGridClearance L M j (spatialRegion (slowWidth M j (L j)) δ E) E B H s t N
        (convolutionDensity f σ ω)} ≤ D/N := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have ht : 0 < (t:ℝ)-(s:ℝ) := sub_pos.mpr (by exact_mod_cast hst)
  obtain ⟨D,hD,hh⟩ := slow_regional_step_bound hμ hrad hf hσ ha hb hX h hH hδ B ht
  refine ⟨D,hD,?_⟩
  filter_upwards [hh,eventually_gt_atTop 0] with N hN hN'
  filter_upwards [hN] with j hj
  exact fun E => slow_grid_failure_bound hN' fun k => hj _ _ (uniformTimes_real_step s t N k) E

theorem slow_regional_link (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (S : Set (Pt 2)) (w : RationalTrajectory) (hst : s < t) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] g ∧
      ∀ ω, PriceClearance S (convolutionDensity f σ ω)
        (slowPoint L M j s (w s)) (slowPoint L M j t (w t)) →
        g ω = linkCost (slowRational hf hσ hb L M j ω) w s t := by
  obtain ⟨T,hT,he⟩ := regional_passage_proxy hf hσ ha hb S
    (slowPoint L M j s (w s)) (slowPoint L M j t (w t))
  refine ⟨fun ω => (T ω - ((t:ℝ)-(s:ℝ))*L j)/slowScale M j (L j),?_,?_⟩
  · let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact (hT.sub measurable_const).div_const _
  · intro ω hω
    dsimp only
    rw [he ω hω,linkCost_strict _ _ hst]
    rfl

theorem slow_regional_mesh (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (S : Set (Pt 2)) (hst : s < t) (hN : 0 < N)
    (hw : w ∈ pathWindow (Icc s t) E B H) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] g ∧
      ∀ ω, SlowGridClearance L M j S E B H s t N (convolutionDensity f σ ω) →
        g ω = meshCost (slowRational hf hσ hb L M j ω) w (uniformTimes s t N) N := by
  choose g hg he using fun k => slow_regional_link hf hσ ha hb L M j S w
    (uniformTimes_strict hst hN (Nat.lt_succ_self k))
  refine ⟨fun ω => ∑ k ∈ Finset.range N, g k ω,?_,?_⟩
  · let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact Finset.measurable_fun_sum _ (fun k _ => hg k)
  · intro ω hω
    exact Finset.sum_congr rfl fun k hk =>
      he k ω (hω.link hw hst (Finset.mem_range.mp hk))

theorem slow_regional_minimum (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (S : Set (Pt 2)) (hst : s < t) (hN : 0 < N)
    (hK : K ⊆ pathWindow (Icc s t) E B H) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] g ∧
      ∀ ω, SlowGridClearance L M j S E B H s t N (convolutionDensity f σ ω) →
        g ω = meshMinimum K (uniformTimes s t N) N (slowRational hf hσ hb L M j ω) := by
  obtain ⟨D,hDc,hDd⟩ := TopologicalSpace.exists_countable_dense K
  let : Countable D := hDc.to_subtype
  choose g hg he using fun w : D => slow_regional_mesh hf hσ ha hb L M j S hst hN
    (hK w.val.property)
  refine ⟨fun ω => ⨅ w, g w ω,?_,?_⟩
  · let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact Measurable.iInf hg
  · intro ω hω
    rw [meshMinimum_dense hDd]
    exact iInf_congr fun w => he w ω hω

theorem slow_regional_cost (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hst : s < t)
    (hK : K ⊆ pathWindow (Icc s t) E B H) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo (spatialRegion (slowWidth M j (L j)) δ E)] g ∧
        μ.real {ω | g ω ≠ meshMinimum K (uniformTimes s t N) N (slowRational hf hσ hb L M j ω)} ≤ ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨D,hD,hh⟩ := slow_regional_grid_bound hμ hrad hf hσ ha hb hX h hH hδ B hst
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop D
  filter_upwards [hh,eventually_gt_atTop 0,ht.eventually (ge_mem_nhds hε)] with N hN hN' hne
  filter_upwards [hN] with j hj
  obtain ⟨g,hg,he⟩ := slow_regional_minimum hf hσ ha hb L M j
    (spatialRegion (slowWidth M j (L j)) δ E) hst hN' hK
  refine ⟨g,hg,(measureReal_mono ?_).trans ((hj E).trans hne)⟩
  exact fun ω hω h' => hω (he ω h')

end FPP3
