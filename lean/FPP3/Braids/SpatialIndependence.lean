module

public import FPP3.Braids.ContinuumRecords
public import FPP3.Braids.CovarianceDrop
public import FPP3.Braids.CriticalLimit
public import FPP3.Braids.LocalIndependence
public import FPP3.Braids.SpatialEvents
public import FPP3.Braids.SpatialRegion
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial independence on rational path data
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

theorem spatial_local_event (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hδ : 0 < δ) (hA : A ∈ spatialEvents E) :
    LocalEvent μ (fun j => recordRational hf hσ hb L M (φ j))
      (fun j => regionInfo (spatialRegion (recordWidth M (φ j) (L (φ j))) δ E))
      (ν : Measure RationalField) A := by
  obtain ⟨s,t,B,H,c,K,hst,hH,hc,hK,rfl⟩ := hA
  exact local_mesh_event hμ hrad hf hσ ha hb hX h hφ hcomp hδ hst hH hc hK c

theorem spatial_noise_indep (hμ : IsWhiteNoise id μ)
    (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hδ : 0 < δ) (hsep : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    ∀ᶠ j in atTop, Indep
      (regionInfo (spatialRegion (recordWidth M (φ j) (L (φ j))) δ E₁))
      (regionInfo (spatialRegion (recordWidth M (φ j) (L (φ j))) δ E₂)) μ := by
  filter_upwards [hφ.tendsto_atTop.eventually (spatialRegion_eventually h hδ hsep)] with j hj
  exact whiteNoise_regions_indep hμ (hj.mono interior_subset interior_subset)

def RationalSpatialIndependence (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ (E₁ E₂ : Set BraidSpace) (δ : ℝ), 0 < δ →
    (∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) →
    Indep (spatialActionInfo E₁) (spatialActionInfo E₂) (ν : Measure RationalField)

theorem rational_spatial_independence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) :
    RationalSpatialIndependence ν := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hw : UnitWeakLimit μ (fun j => recordRational hf hσ hb L M (φ j)) (ν : Measure RationalField) :=
    unitWeakLimit_of_probabilityLaw
      (fun j => recordRational_measurable hf hσ ha hb L M (φ j)) hν
  intro E₁ E₂ δ hδ hsep
  exact independent_local_generators
    (M₁ := (fun j => regionInfo (spatialRegion (recordWidth M (φ j) (L (φ j))) δ E₁)))
    (M₂ := (fun j => regionInfo (spatialRegion (recordWidth M (φ j) (L (φ j))) δ E₂)))
    hw (fun _ => regionInfo_le _) (fun _ => regionInfo_le _)
    (spatial_noise_indep hμ h hφ hδ hsep)
    (𝒜 := spatialEvents E₁) (ℬ := spatialEvents E₂)
    (fun _ hA => spatial_local_event hμ hrad hf hσ ha hb hX h hφ hcomp hδ hA)
    (fun _ hB => spatial_local_event hμ hrad hf hσ ha hb hX h hφ hcomp hδ hB)

theorem rational_spatial_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      CriticalLimit ν ∧ RationalSpatialIndependence ν := by
  obtain ⟨φ,ν,hφ,hν,hc⟩ := rational_critical_limit hμ hrad hf hσ ha hb hX h
  exact ⟨φ,ν,hφ,hν,hc,rational_spatial_independence hμ hrad hf hσ ha hb hX h hφ hν hc.1⟩

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {D : ℕ → BraidSpace} {G : RationalField → ℝ}

theorem continuum_spatial_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    ∃ ν : ProbabilityMeasure RationalField, CriticalLimit ν ∧ RationalSpatialIndependence ν ∧
      ∀ e : BraidSpace, ‖e‖ = 1 → ∃ s t : ℝ, 0 < s ∧ s < t ∧
      flatCovariance ν (t • e) < flatCovariance ν (s • e) := by
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨u,M,L,hu,hX,h⟩ := continuum_critical_records hW hrad hf hσ ha hb hfail
  obtain ⟨_,ν,_,_,hν,hs⟩ := rational_spatial_limit hμ hrad hf (hσ.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hX h
  exact ⟨ν,hν,hs,critical_covariance_drop hν⟩

end FPP3
