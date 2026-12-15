module

public import FPP3.Braids.AssociationLimit
public import FPP3.Braids.ContinuumPairs
public import FPP3.Braids.RegionalPair
public import FPP3.Braids.SpatialIndependence
public import FPP3.Prism.Occupation
public import Mathlib.Topology.UniformSpace.CompactConvergence
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive correlation of decreasing events in a rational critical field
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
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {Y : RationalField} {A' : Set RationalField}

def FieldLe (X Y : RationalField) : Prop :=
  ∀ i w, X i w ≤ Y i w

abbrev OrderIndex := RationalStep × ℕ

noncomputable def orderObservations (X : RationalField) (i : OrderIndex) : ℝ :=
  X i.1 (denseSeq BraidPair i.2)

theorem orderObservations_continuous : Continuous orderObservations :=
  continuous_pi fun i => continuous_rational_eval i.1 (denseSeq BraidPair i.2)

theorem orderObservations_le : orderObservations X ≤ orderObservations Y ↔ FieldLe X Y := by
  constructor
  · intro h i w
    exact (denseRange_denseSeq BraidPair).induction_on w
      (isClosed_le (X i).continuous (Y i).continuous) (fun n => h (i,n))
  · exact fun h i => h _ _

theorem fieldLe_closed : IsClosed {z : RationalField × RationalField | FieldLe z.1 z.2} := by
  unfold FieldLe
  refine closed_all fun i => closed_all fun w => ?_
  exact isClosed_le ((continuous_rational_eval i w).comp continuous_fst)
    ((continuous_rational_eval i w).comp continuous_snd)

def LowerField (A : Set RationalField) : Prop :=
  ∀ X Y, FieldLe X Y → Y ∈ A → X ∈ A

theorem lowerField_iff : LowerField A ↔ LowerObservation orderObservations A :=
  ⟨fun h X Y hxy => h X Y (orderObservations_le.mp hxy),
    fun h X Y hxy => h X Y (orderObservations_le.mpr hxy)⟩

def RationalAssociated (ν : ProbabilityMeasure RationalField) : Prop :=
  LowerAssociated (ν : Measure RationalField) orderObservations

theorem rational_positive (h : RationalAssociated ν)
    (hA : MeasurableSet A) (hB : MeasurableSet A') (ha : LowerField A) (hb : LowerField A') :
    (ν : Measure RationalField).real A * (ν : Measure RationalField).real A' ≤
      (ν : Measure RationalField).real (A ∩ A') :=
  h A A' hA hB (lowerField_iff.mp ha) (lowerField_iff.mp hb)

theorem recordField_order (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < recordScale M j (L j)) {ω ω' : WhiteNoiseConfig (Pt 2)}
    (hd : DensityOrder univ (convolutionDensity f σ ω) (convolutionDensity f σ ω')) :
    FieldLe (recordRational hf hσ hb L M j ω) (recordRational hf hσ hb L M j ω') := by
  intro i w
  refine div_le_div_of_nonneg_right (sub_le_sub ?_ le_rfl) hQ.le
  exact passageTime_mono (M := b) (ρ := convolutionDensity f σ ω)
    (σ := convolutionDensity f σ ω') (fun _ => ha.le.trans (hb _).1) (fun _ => (hb _).2)
    (fun z => hd z (subset_univ _))

theorem recordField_lower (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hQ : 0 < recordScale M j (L j)) (ha' : LowerObservation orderObservations A) :
    DecreasingEvent f σ univ (recordRational hf hσ hb L M j ⁻¹' A) :=
  fun _ _ hd => lowerField_iff.mpr ha' _ _ (recordField_order hf hσ ha hb hQ hd)

theorem record_associated (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hQ : 0 < recordScale M j (L j)) :
    LowerAssociated (rationalLaw hμ hf hσ ha hb L M j : Measure RationalField)
      orderObservations := by
  intro A B hA hB ha' hb'
  have hg := recordRational_measurable hf hσ ha hb L M j
  have hh := regional_harris hμ hf₀ hf hσ hm (hg hA) (hg hB)
    (recordField_lower hf hσ ha hb hQ ha') (recordField_lower hf hσ ha hb hQ hb')
  simp only [measureReal_def,rationalLaw_measure,Measure.map_apply hg hA,
    Measure.map_apply hg hB,Measure.map_apply hg (hA.inter hB),preimage_inter]
  exact hh

theorem rational_polish : PolishSpace RationalField := by
  let : IsCompletelyMetrizableSpace BraidSlice :=
    IsCompletelyMetrizableSpace.of_completeSpace_metrizable
  let : IsCompletelyMetrizableSpace RationalField :=
    IsCompletelyMetrizableSpace.pi_countable
  exact PolishSpace.mk

attribute [local instance] rational_polish

theorem limit_associated (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords μ (axialError f σ) M L)
    (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    RationalAssociated ν := by
  refine association_limit orderObservations_continuous hν ?_
  exact Eventually.of_forall fun j => record_associated hμ hf hσ ha hb hf₀ hm
    (recordScale_pos h.1 _ (critical_length_pos h (φ j)))

theorem rational_associated_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      CriticalLimit ν ∧ RationalSpatialIndependence ν ∧ RationalPairComparison ν ∧ RationalAssociated ν := by
  obtain ⟨φ,ν,hφ,hν,hc,hs,hp⟩ := rational_pair_limit hμ hrad hf hσ ha hb hX h hf₀ hm
  exact ⟨φ,ν,hφ,hν,hc,hs,hp,limit_associated hμ hf hσ ha hb h hν
    hf₀ hm⟩

theorem continuum_associated_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hf₀ : ∀ x, 0 ≤ f x) (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    ∃ ν : ProbabilityMeasure RationalField, CriticalLimit ν ∧ RationalSpatialIndependence ν ∧
      RationalPairComparison ν ∧ RationalAssociated ν ∧
      ∀ e : BraidSpace, ‖e‖ = 1 → ∃ s t : ℝ, 0 < s ∧ s < t ∧
      flatCovariance ν (t • e) < flatCovariance ν (s • e) := by
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨d,hm⟩ := signed_response_order hd
  obtain ⟨u,M,L,hu,hX,h⟩ := continuum_critical_records hW hrad hf hσ ha hb hfail
  obtain ⟨_,ν,_,_,hν,hs,hp,ha⟩ := rational_associated_limit hμ hrad hf (hσ.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hX h hf₀
    (d := d) (fun x y hxy => div_le_div_of_nonneg_right (hm x y hxy) hu.le)
  exact ⟨ν,hν,hs,hp,ha,critical_covariance_drop hν⟩

end FPP3
