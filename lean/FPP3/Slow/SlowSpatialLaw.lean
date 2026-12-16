module

public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowRegionalGrid
public import FPP3.Slow.SlowSpatialRegion
public import FPP3.Braids.SpatialIndependence
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence of separated spatial actions
-/

public section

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
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space

theorem slow_local_mesh_event (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hδ : 0 < δ) (hst : s < t) (hH : 0 ≤ H) (hc : IsCompact K)
    (hK : K ⊆ pathWindow (Icc s t) E B H) (c : ℝ) :
    LocalEvent μ (fun j => slowRational hf hσ hb L M (φ j))
      (fun j => regionInfo (spatialRegion (slowWidth M (φ j) (L (φ j))) δ E))
      (ν : Measure RationalField) (actionHit K (Icc s t) s t c) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  rcases K.eq_empty_or_nonempty with h₀ | hne
  · have hh : actionHit K (Icc s t) s t c = ∅ := by
      ext X
      simp [actionHit,h₀]
    rw [hh]
    exact LocalEvent.empty _ _ _ _
  let G := fun n => meshMinimum K (uniformTimes s t (Nat.factorial n)) (Nat.factorial n)
  refine local_threshold (G := G) (c := c) (actionHit_measurable hc _ _ _ _)
    (fun n => meshMinimum_continuous hc _ _) ?_ ?_
  · exact hcomp.mono fun _ hx => meshMinimum_action hx hst hc hne c
  · intro ε hε
    have hh := slow_regional_cost hμ hrad hf hσ ha hb hX h hH hδ hst hK hε
    exact (factorial_tendsto_atTop.eventually hh).mono
      (fun _ hn => hφ.tendsto_atTop.eventually hn)

theorem slow_spatial_local_event (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hδ : 0 < δ) (hA : A ∈ spatialEvents E) :
    LocalEvent μ (fun j => slowRational hf hσ hb L M (φ j))
      (fun j => regionInfo (spatialRegion (slowWidth M (φ j) (L (φ j))) δ E))
      (ν : Measure RationalField) A := by
  obtain ⟨s,t,B,H,c,K,hst,hH,hc,hK,rfl⟩ := hA
  exact slow_local_mesh_event hμ hrad hf hσ ha hb hX h hφ hcomp hδ hst hH hc hK c

theorem slow_spatial_noise_indep (hμ : IsWhiteNoise id μ)
    (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hδ : 0 < δ) (hsep : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    ∀ᶠ j in atTop, Indep
      (regionInfo (spatialRegion (slowWidth M (φ j) (L (φ j))) δ E₁))
      (regionInfo (spatialRegion (slowWidth M (φ j) (L (φ j))) δ E₂)) μ := by
  filter_upwards [hφ.tendsto_atTop.eventually (slow_spatialRegion_eventually h hδ hsep)] with j hj
  exact whiteNoise_regions_indep hμ (hj.mono interior_subset interior_subset)

theorem slow_rational_spatial_independence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) :
    RationalSpatialIndependence ν := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hw : UnitWeakLimit μ (fun j => slowRational hf hσ hb L M (φ j)) (ν : Measure RationalField) :=
    unitWeakLimit_of_probabilityLaw
      (fun j => slowRational_measurable hf hσ ha hb L M (φ j)) hν
  intro E₁ E₂ δ hδ hsep
  exact independent_local_generators
    (M₁ := (fun j => regionInfo (spatialRegion (slowWidth M (φ j) (L (φ j))) δ E₁)))
    (M₂ := (fun j => regionInfo (spatialRegion (slowWidth M (φ j) (L (φ j))) δ E₂)))
    hw (fun _ => regionInfo_le _) (fun _ => regionInfo_le _)
    (slow_spatial_noise_indep hμ h hφ hδ hsep)
    (𝒜 := spatialEvents E₁) (ℬ := spatialEvents E₂)
    (fun _ hA => slow_spatial_local_event hμ hrad hf hσ ha hb hX h hφ hcomp hδ hA)
    (fun _ hB => slow_spatial_local_event hμ hrad hf hσ ha hb hX h hφ hcomp hδ hB)

end FPP3
