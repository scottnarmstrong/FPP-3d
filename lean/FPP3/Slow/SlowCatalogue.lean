module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowPathRegions
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RecordMeshPair
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of prices on a finite mesh
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}

theorem slow_monotone_link (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < slowScale M j (L j))
    (S : Set (Pt 2)) (w : RationalTrajectory) (hst : s < t) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable g ∧
      (∀ ω ω', DensityOrder S (convolutionDensity f σ ω) (convolutionDensity f σ ω') → g ω ≤ g ω') ∧
      (∀ ω, linkCost (slowRational hf hσ hb L M j ω) w s t ≤ g ω) ∧
      ∀ ω, PriceClearance S (convolutionDensity f σ ω)
        (slowPoint L M j s (w s)) (slowPoint L M j t (w t)) →
        g ω = linkCost (slowRational hf hσ hb L M j ω) w s t := by
  obtain ⟨T,hT,hm,hl,he⟩ := monotone_proxy hf hσ ha hb S
    (slowPoint L M j s (w s)) (slowPoint L M j t (w t))
  refine ⟨fun ω => (T ω - ((t:ℝ)-(s:ℝ))*L j)/slowScale M j (L j),?_,?_,?_,?_⟩
  · exact ((hT.mono (regionInfo_le S) le_rfl).sub measurable_const).div_const _
  · exact fun ω ω' hw => div_le_div_of_nonneg_right (sub_le_sub (hm _ _ hw) le_rfl) hQ.le
  · intro ω
    rw [linkCost_strict _ _ hst]
    exact div_le_div_of_nonneg_right (sub_le_sub (hl ω) le_rfl) hQ.le
  · intro ω hω
    dsimp only
    rw [he ω hω,linkCost_strict _ _ hst]
    rfl

theorem slow_monotone_mesh (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < slowScale M j (L j))
    (δ : ℝ) (hst : s < t) (hN : 0 < N) (hw : w ∈ pathWindow (Icc s t) E B H) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable g ∧
      (∀ ω ω', DensityOrder (slowPathRegion L M j δ s t w)
        (convolutionDensity f σ ω) (convolutionDensity f σ ω') → g ω ≤ g ω') ∧
      (∀ ω, meshCost (slowRational hf hσ hb L M j ω) w (uniformTimes s t N) N ≤ g ω) ∧
      ∀ ω, SlowMeshBoxClearance L M j δ B H s t N (convolutionDensity f σ ω) →
        g ω = meshCost (slowRational hf hσ hb L M j ω) w (uniformTimes s t N) N := by
  choose g hg hm hl he using fun k =>
    slow_monotone_link hf hσ ha hb hQ (slowPathRegion L M j δ s t w) w
      (uniformTimes_strict hst hN (Nat.lt_succ_self k))
  refine ⟨fun ω => ∑ k ∈ Finset.range N, g k ω,Finset.measurable_fun_sum _ (fun k _ => hg k),?_,?_,?_⟩
  · exact fun _ _ h => Finset.sum_le_sum fun k _ => hm k _ _ h
  · exact fun ω => Finset.sum_le_sum fun k _ => hl k ω
  · exact fun ω hω => Finset.sum_congr rfl fun k hk =>
      he k ω (hω.path hw hst (Finset.mem_range.mp hk))

theorem slow_monotone_mesh_event (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < slowScale M j (L j))
    (δ : ℝ) (hst : s < t) (hN : 0 < N) (hw : w ∈ pathWindow (Icc s t) E B H) (c : ℝ) :
    ∃ A : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet A ∧
      DecreasingEvent f σ (slowPathRegion L M j δ s t w) A ∧
      (∀ ω ∈ A, meshCost (slowRational hf hσ hb L M j ω) w (uniformTimes s t N) N < c) ∧
      ∀ ω, SlowMeshBoxClearance L M j δ B H s t N (convolutionDensity f σ ω) →
        meshCost (slowRational hf hσ hb L M j ω) w (uniformTimes s t N) N < c → ω ∈ A := by
  obtain ⟨g,hg,hm,hl,he⟩ := slow_monotone_mesh hf hσ ha hb hQ δ hst hN hw
  refine ⟨{ω | g ω < c},measurableSet_lt hg measurable_const,
    fun _ _ h hh => (hm _ _ h).trans_lt hh,fun _ hh => (hl _).trans_lt hh,?_⟩
  exact fun ω h h' => (he ω h).trans_lt h'


end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}

def SlowCatalogueClearance {I : Type*} (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (δ B H : ℝ)
    (l₀ l₁ : I → ℚ) (N : ℕ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ i, SlowMeshBoxClearance L M j δ B H (l₀ i) (l₁ i) N ρ

theorem slow_catalogue_failure [Fintype I] [IsFiniteMeasure μ] (hε : 0 < ε)
    (h : ∀ i, μ.real {ω | ¬ SlowMeshBoxClearance L M j δ B H (l₀ i) (l₁ i) N (convolutionDensity f σ ω)} ≤
      ε / ((Fintype.card I:ℝ)+1)) :
    μ.real {ω | ¬ SlowCatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω)} ≤ ε := by
  let D (i : I) := {ω | ¬ SlowMeshBoxClearance L M j δ B H (l₀ i) (l₁ i) N (convolutionDensity f σ ω)}
  refine (finite_failure_union (P := μ) (A := D) ?_ h).trans ?_
  · intro ω hω
    by_contra he
    exact hω (fun i => Classical.byContradiction fun hn => he (mem_iUnion.mpr ⟨i,hn⟩))
  · rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [hε]

theorem slow_catalogue_bound [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hl : ∀ i, l₀ i < l₁ i) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, μ.real {ω | ¬ SlowCatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω)} ≤ ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he : 0 < ε / ((Fintype.card I:ℝ)+1) := by positivity
  have hh := fun i => slow_box_grid_bound hμ hrad hf hσ ha hb hX h hH hδ B (hl i) he
  filter_upwards [eventually_all.mpr hh] with N hN
  filter_upwards [eventually_all.mpr hN] with j hj
  exact slow_catalogue_failure hε hj

theorem slow_mesh_list (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < slowScale M j (L j))
    (hN : 0 < N) (δ : ℝ) (hl : ∀ i, l₀ i < l₁ i)
    (hx : ∀ r, X₀ r ∈ pathWindow (Icc (l₀ (α r)) (l₁ (α r))) univ B H) (c₀ : J → ℝ) :
    ∃ A : J → Set (WhiteNoiseConfig (Pt 2)), (∀ r, MeasurableSet (A r)) ∧
      (∀ r, DecreasingEvent f σ (slowPathRegion L M j δ (l₀ (α r)) (l₁ (α r)) (X₀ r)) (A r)) ∧
      (∀ r, A r ⊆ slowRational hf hσ hb L M j ⁻¹' meshPass l₀ l₁ α X₀ c₀ N r) ∧
      ∀ r ω, ω ∉ {ω | ¬ SlowCatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω)} →
        ω ∈ slowRational hf hσ hb L M j ⁻¹' meshPass l₀ l₁ α X₀ c₀ N r → ω ∈ A r := by
  choose A hm hd hs he using fun r => slow_monotone_mesh_event hf hσ ha hb hQ δ
    (hl (α r)) hN (hx r) (c₀ r)
  refine ⟨A,hm,hd,fun r _ h => hs r _ h,?_⟩
  intro r ω hω
  have hh : SlowCatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω) :=
    Classical.byContradiction fun hn => hω hn
  exact he r ω (hh (α r))

theorem slowRecord_mesh_pair [Fintype I] [Countable J] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hx : ∀ r, X₀ r ∈ pathWindow (Icc (l₀ (α r)) (l₁ (α r))) univ B H)
    (hy : ∀ r, X₁ r ∈ pathWindow (Icc (l₀ (β r)) (l₁ (β r))) univ B H)
    (hs : ∀ r, GraphSeparated δ (l₀ (α r)) (l₁ (α r)) (l₀ (β r)) (l₁ (β r)) (X₀ r) (X₁ r))
    (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, ∀ c₀ c₁ : J → ℝ,
      let Q := (slowLawAt hμ hf hσ ha hb L M j : Measure RationalField)
      Q.real (commonEvent (meshPass l₀ l₁ α X₀ c₀ N) (meshPass l₀ l₁ β X₁ c₁ N)) ≤
        (Q.prod Q).real (pairedEvent (meshPass l₀ l₁ α X₀ c₀ N) (meshPass l₀ l₁ β X₁ c₁ N)) + ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  filter_upwards [slow_catalogue_bound hμ hrad hf hσ ha hb hX h hH hδ B hl (half_pos hε),
    eventually_gt_atTop 0] with N hN hN'
  filter_upwards [hN,slow_pathRegion_disjoint h hδ] with j hj hd
  intro c₀ c₁
  have hQ := slowScale_pos h.1 j (slow_length_pos h j)
  obtain ⟨A,hA,hA',ha',he⟩ := slow_mesh_list hf hσ ha hb hQ hN' δ hl hx c₀
  obtain ⟨D,hD,hD',hb',he'⟩ := slow_mesh_list hf hσ ha hb hQ hN' δ hl hy c₁
  have hh := regional_pair hμ hf₀ hf hσ hm hA hD hA' hD'
    (fun r => hd _ _ _ _ _ _ (hs r))
  have hr := restricted_lists ha' hb' he he' hh
  have ht : MeasurePreserving (slowRational hf hσ hb L M j) μ
      (slowLawAt hμ hf hσ ha hb L M j : Measure RationalField) := ⟨slowRational_measurable hf hσ ha hb L M j,rfl⟩
  have hu := fun r => (meshPass_open l₀ l₁ α X₀ c₀ N r).measurableSet
  have hv := fun r => (meshPass_open l₀ l₁ β X₁ c₁ N r).measurableSet
  dsimp only
  rw [common_preimage ht hu hv,paired_preimage ht hu hv]
  exact hr.trans (add_le_add le_rfl ((add_le_add hj hj).trans_eq (add_halves ε)))

end

end FPP3
