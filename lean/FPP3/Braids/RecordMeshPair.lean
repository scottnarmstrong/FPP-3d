module

public import FPP3.Braids.PairedApproximation
public import FPP3.Braids.RegionalPair
public import FPP3.Braids.SpaceTimeMesh
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The disjoint occurrence bound for countably many path pairs on an original record
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}

theorem monotone_link (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < recordScale M j (L j))
    (S : Set (Pt 2)) (w : RationalTrajectory) (hst : s < t) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable g ∧
      (∀ ω ω', DensityOrder S (convolutionDensity f σ ω) (convolutionDensity f σ ω') → g ω ≤ g ω') ∧
      (∀ ω, linkCost (recordRational hf hσ hb L M j ω) w s t ≤ g ω) ∧
      ∀ ω, PriceClearance S (convolutionDensity f σ ω)
        (recordPoint L M j s (w s)) (recordPoint L M j t (w t)) →
        g ω = linkCost (recordRational hf hσ hb L M j ω) w s t := by
  obtain ⟨T,hT,hm,hl,he⟩ := monotone_proxy hf hσ ha hb S
    (recordPoint L M j s (w s)) (recordPoint L M j t (w t))
  refine ⟨fun ω => (T ω - ((t:ℝ)-(s:ℝ))*L j)/recordScale M j (L j),?_,?_,?_,?_⟩
  · exact ((hT.mono (regionInfo_le S) le_rfl).sub measurable_const).div_const _
  · exact fun ω ω' hw => div_le_div_of_nonneg_right (sub_le_sub (hm _ _ hw) le_rfl) hQ.le
  · intro ω
    rw [linkCost_strict _ _ hst]
    exact div_le_div_of_nonneg_right (sub_le_sub (hl ω) le_rfl) hQ.le
  · intro ω hω
    dsimp only
    rw [he ω hω,linkCost_strict _ _ hst]
    rfl

theorem monotone_mesh (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < recordScale M j (L j))
    (δ : ℝ) (hst : s < t) (hN : 0 < N) (hw : w ∈ pathWindow (Icc s t) E B H) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable g ∧
      (∀ ω ω', DensityOrder (pathRegion L M j δ s t w)
        (convolutionDensity f σ ω) (convolutionDensity f σ ω') → g ω ≤ g ω') ∧
      (∀ ω, meshCost (recordRational hf hσ hb L M j ω) w (uniformTimes s t N) N ≤ g ω) ∧
      ∀ ω, MeshBoxClearance L M j δ B H s t N (convolutionDensity f σ ω) →
        g ω = meshCost (recordRational hf hσ hb L M j ω) w (uniformTimes s t N) N := by
  choose g hg hm hl he using fun k =>
    monotone_link hf hσ ha hb hQ (pathRegion L M j δ s t w) w
      (uniformTimes_strict hst hN (Nat.lt_succ_self k))
  refine ⟨fun ω => ∑ k ∈ Finset.range N, g k ω,Finset.measurable_fun_sum _ (fun k _ => hg k),?_,?_,?_⟩
  · exact fun _ _ h => Finset.sum_le_sum fun k _ => hm k _ _ h
  · exact fun ω => Finset.sum_le_sum fun k _ => hl k ω
  · exact fun ω hω => Finset.sum_congr rfl fun k hk =>
      he k ω (hω.path hw hst (Finset.mem_range.mp hk))

theorem monotone_mesh_event (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < recordScale M j (L j))
    (δ : ℝ) (hst : s < t) (hN : 0 < N) (hw : w ∈ pathWindow (Icc s t) E B H) (c : ℝ) :
    ∃ A : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet A ∧
      DecreasingEvent f σ (pathRegion L M j δ s t w) A ∧
      (∀ ω ∈ A, meshCost (recordRational hf hσ hb L M j ω) w (uniformTimes s t N) N < c) ∧
      ∀ ω, MeshBoxClearance L M j δ B H s t N (convolutionDensity f σ ω) →
        meshCost (recordRational hf hσ hb L M j ω) w (uniformTimes s t N) N < c → ω ∈ A := by
  obtain ⟨g,hg,hm,hl,he⟩ := monotone_mesh hf hσ ha hb hQ δ hst hN hw
  refine ⟨{ω | g ω < c},measurableSet_lt hg measurable_const,
    fun _ _ h hh => (hm _ _ h).trans_lt hh,fun _ hh => (hl _).trans_lt hh,?_⟩
  exact fun ω h h' => (he ω h).trans_lt h'

end FPP3

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω J : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B A' B' : J → Set Ω} {D E : Set Ω} {ε : ℝ}
variable {Ξ : Type*} [MeasurableSpace Ξ] {Q : Measure Ξ}
    {T : Ω → Ξ}

theorem restricted_lists [IsProbabilityMeasure P]
    (hA : ∀ j, A' j ⊆ A j) (hB : ∀ j, B' j ⊆ B j)
    (ha : ∀ j ω, ω ∉ D → ω ∈ A j → ω ∈ A' j)
    (hb : ∀ j ω, ω ∉ E → ω ∈ B j → ω ∈ B' j)
    (h : P.real (commonEvent A' B') ≤ (P.prod P).real (pairedEvent A' B')) :
    P.real (commonEvent A B) ≤ (P.prod P).real (pairedEvent A B) + (P.real D + P.real E) := by
  have hl : ListAgreement D A A' := fun j ω hω => ⟨ha j _ hω,fun hx => hA j hx⟩
  have hr : ListAgreement E B B' := fun j ω hω => ⟨hb j _ hω,fun hx => hB j hx⟩
  refine ((hl.common hr).measure_le (P := P)).trans
    (add_le_add (h.trans (measureReal_mono ?_)) (measureReal_union_le _ _))
  rintro z ⟨j,hj,hj'⟩
  exact ⟨j,hA _ hj,hB _ hj'⟩

theorem common_preimage [Countable J] (hT : MeasurePreserving T P Q)
    {A B : J → Set Ξ} (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j)) :
    Q.real (commonEvent A B) =
      P.real (commonEvent (fun j => T ⁻¹' A j) (fun j => T ⁻¹' B j)) :=
  congrArg ENNReal.toReal (hT.measure_preimage (commonEvent_measurable hA hB).nullMeasurableSet).symm

theorem paired_preimage [Countable J] [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    (hT : MeasurePreserving T P Q) {A B : J → Set Ξ}
    (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j)) :
    (Q.prod Q).real (pairedEvent A B) =
      (P.prod P).real (pairedEvent (fun j => T ⁻¹' A j) (fun j => T ⁻¹' B j)) :=
  congrArg ENNReal.toReal ((hT.prod hT).measure_preimage
    (pairedEvent_measurable hA hB).nullMeasurableSet).symm

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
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

def CatalogueClearance {I : Type*} (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (δ B H : ℝ)
    (l₀ l₁ : I → ℚ) (N : ℕ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ i, MeshBoxClearance L M j δ B H (l₀ i) (l₁ i) N ρ

theorem catalogue_failure [Fintype I] [IsFiniteMeasure μ] (hε : 0 < ε)
    (h : ∀ i, μ.real {ω | ¬ MeshBoxClearance L M j δ B H (l₀ i) (l₁ i) N (convolutionDensity f σ ω)} ≤
      ε / ((Fintype.card I:ℝ)+1)) :
    μ.real {ω | ¬ CatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω)} ≤ ε := by
  let D (i : I) := {ω | ¬ MeshBoxClearance L M j δ B H (l₀ i) (l₁ i) N (convolutionDensity f σ ω)}
  refine (finite_failure_union (P := μ) (A := D) ?_ h).trans ?_
  · intro ω hω
    by_contra he
    exact hω (fun i => Classical.byContradiction fun hn => he (mem_iUnion.mpr ⟨i,hn⟩))
  · rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [hε]

theorem catalogue_bound [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hl : ∀ i, l₀ i < l₁ i) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, μ.real {ω | ¬ CatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω)} ≤ ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he : 0 < ε / ((Fintype.card I:ℝ)+1) := by positivity
  have hh := fun i => box_grid_bound hμ hrad hf hσ ha hb hX h hH hδ B (hl i) he
  filter_upwards [eventually_all.mpr hh] with N hN
  filter_upwards [eventually_all.mpr hN] with j hj
  exact catalogue_failure hε hj

def meshPass {I J : Type*} (l₀ l₁ : I → ℚ) (α : J → I)
    (X₀ : J → RationalTrajectory) (c₀ : J → ℝ) (N : ℕ) (r : J) : Set RationalField :=
  {X | meshCost X (X₀ r) (uniformTimes (l₀ (α r)) (l₁ (α r)) N) N < c₀ r}

theorem meshPass_open (l₀ l₁ : I → ℚ) (α : J → I)
    (X₀ : J → RationalTrajectory) (c₀ : J → ℝ) (N : ℕ) (r : J) :
    IsOpen (meshPass l₀ l₁ α X₀ c₀ N r) :=
  isOpen_lt ((meshCost_continuous _ _).comp
    (continuous_id.prodMk continuous_const)) continuous_const

theorem mesh_list (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < recordScale M j (L j))
    (hN : 0 < N) (δ : ℝ) (hl : ∀ i, l₀ i < l₁ i)
    (hx : ∀ r, X₀ r ∈ pathWindow (Icc (l₀ (α r)) (l₁ (α r))) univ B H) (c₀ : J → ℝ) :
    ∃ A : J → Set (WhiteNoiseConfig (Pt 2)), (∀ r, MeasurableSet (A r)) ∧
      (∀ r, DecreasingEvent f σ (pathRegion L M j δ (l₀ (α r)) (l₁ (α r)) (X₀ r)) (A r)) ∧
      (∀ r, A r ⊆ recordRational hf hσ hb L M j ⁻¹' meshPass l₀ l₁ α X₀ c₀ N r) ∧
      ∀ r ω, ω ∉ {ω | ¬ CatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω)} →
        ω ∈ recordRational hf hσ hb L M j ⁻¹' meshPass l₀ l₁ α X₀ c₀ N r → ω ∈ A r := by
  choose A hm hd hs he using fun r => monotone_mesh_event hf hσ ha hb hQ δ
    (hl (α r)) hN (hx r) (c₀ r)
  refine ⟨A,hm,hd,fun r _ h => hs r _ h,?_⟩
  intro r ω hω
  have hh : CatalogueClearance L M j δ B H l₀ l₁ N (convolutionDensity f σ ω) :=
    Classical.byContradiction fun hn => hω hn
  exact he r ω (hh (α r))

theorem record_mesh_pair [Fintype I] [Countable J] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hx : ∀ r, X₀ r ∈ pathWindow (Icc (l₀ (α r)) (l₁ (α r))) univ B H)
    (hy : ∀ r, X₁ r ∈ pathWindow (Icc (l₀ (β r)) (l₁ (β r))) univ B H)
    (hs : ∀ r, GraphSeparated δ (l₀ (α r)) (l₁ (α r)) (l₀ (β r)) (l₁ (β r)) (X₀ r) (X₁ r))
    (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, ∀ c₀ c₁ : J → ℝ,
      let Q := (rationalLaw hμ hf hσ ha hb L M j : Measure RationalField)
      Q.real (commonEvent (meshPass l₀ l₁ α X₀ c₀ N) (meshPass l₀ l₁ β X₁ c₁ N)) ≤
        (Q.prod Q).real (pairedEvent (meshPass l₀ l₁ α X₀ c₀ N) (meshPass l₀ l₁ β X₁ c₁ N)) + ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  filter_upwards [catalogue_bound hμ hrad hf hσ ha hb hX h hH hδ B hl (half_pos hε),
    eventually_gt_atTop 0] with N hN hN'
  filter_upwards [hN,pathRegion_disjoint h hδ] with j hj hd
  intro c₀ c₁
  have hQ := recordScale_pos h.1 j (critical_length_pos h j)
  obtain ⟨A,hA,hA',ha',he⟩ := mesh_list hf hσ ha hb hQ hN' δ hl hx c₀
  obtain ⟨D,hD,hD',hb',he'⟩ := mesh_list hf hσ ha hb hQ hN' δ hl hy c₁
  have hh := regional_pair hμ hf₀ hf hσ hm hA hD hA' hD'
    (fun r => hd _ _ _ _ _ _ (hs r))
  have hr := restricted_lists ha' hb' he he' hh
  have ht : MeasurePreserving (recordRational hf hσ hb L M j) μ
      (rationalLaw hμ hf hσ ha hb L M j : Measure RationalField) := ⟨recordRational_measurable hf hσ ha hb L M j,rfl⟩
  have hu := fun r => (meshPass_open l₀ l₁ α X₀ c₀ N r).measurableSet
  have hv := fun r => (meshPass_open l₀ l₁ β X₁ c₁ N r).measurableSet
  dsimp only
  rw [common_preimage ht hu hv,paired_preimage ht hu hv]
  exact hr.trans (add_le_add le_rfl ((add_le_add hj hj).trans_eq (add_halves ε)))

end FPP3
