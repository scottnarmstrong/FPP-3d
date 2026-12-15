module

public import FPP3.Braids.IndependentSelection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Keeping a lower bound near the path after a remote exchange
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}

def someExchange (τ : ℕ → ℚ) (N : ℕ) (E : Set BraidSpace) (L : Set BraidPair) (D : ℝ) :
    Set (RationalField × RationalField) :=
  ⋃ S : Finset (Fin N), exchangeRoute τ S E L D

def bestExchange (τ : ℕ → ℚ) (N : ℕ) (E₁ E₂ : Set BraidSpace)
    (L₁ L₂ : Set BraidPair) (D₁ D₂ : ℝ) : Set (RationalField × RationalField) :=
  ⋃ S : Finset (Fin N), exchangeRoute τ S E₁ L₁ D₁ ∩ (exchangeRoute τ S E₂ L₂ D₂)ᶜ

theorem exchangeRoute_measurable (hE : IsCompact E) (hL : IsClosed L)
    (hτ : StrictMono τ) (S : Finset (Fin N)) (D : ℝ) :
    MeasurableSet (exchangeRoute τ S E L D) :=
  pairSpatialInfo_le E _ (exchangeRoute_spatial hE hL hτ S D)

theorem someExchange_measurable (hE : IsCompact E) (hL : IsClosed L)
    (hτ : StrictMono τ) (N : ℕ) (D : ℝ) : MeasurableSet (someExchange τ N E L D) :=
  MeasurableSet.iUnion fun _ => exchangeRoute_measurable hE hL hτ _ _

theorem bestExchange_measurable (h₁ : IsCompact E₁) (h₂ : IsCompact E₂)
    (hl : IsClosed L₁) (hl' : IsClosed L₂) (hτ : StrictMono τ) (N : ℕ) (D₁ D₂ : ℝ) :
    MeasurableSet (bestExchange τ N E₁ E₂ L₁ L₂ D₁ D₂) :=
  MeasurableSet.iUnion fun _ => (exchangeRoute_measurable h₁ hl hτ _ _).inter
    (exchangeRoute_measurable h₂ hl' hτ _ _).compl

theorem bestExchange_failure (hν : RationalSpatialIndependence ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y)
    (h₁ : IsCompact E₁) (h₂ : IsCompact E₂)
    (hl : IsClosed L₁) (hl' : IsClosed L₂) (hτ : StrictMono τ) (hε : 0 ≤ ε)
    (hf : ∀ S : Finset (Fin N), (fieldPairLaw ν).real (exchangeRoute τ S E₂ L₂ D₂) ≤ ε)
    (D₁ : ℝ) :
    (fieldPairLaw ν).real (bestExchange τ N E₁ E₂ L₁ L₂ D₁ D₂)ᶜ ≤
      (fieldPairLaw ν).real (someExchange τ N E₁ L₁ D₁)ᶜ + ε := by
  have he := independent_selection (pairSpatialInfo_le E₁) (pairSpatialInfo_le E₂)
    (pair_spatial_indep hν hδ hd) (fun S => exchangeRoute_spatial h₁ hl hτ S D₁)
    (fun S => exchangeRoute_spatial h₂ hl' hτ S D₂) hf Finset.univ
  simp only [Finset.mem_univ,iUnion_true] at he
  change (fieldPairLaw ν).real (someExchange τ N E₁ L₁ D₁) * (1-ε) ≤
    (fieldPairLaw ν).real (bestExchange τ N E₁ E₂ L₁ L₂ D₁ D₂) at he
  rw [measureReal_compl (bestExchange_measurable h₁ h₂ hl hl' hτ _ _ _),
    measureReal_compl (someExchange_measurable h₁ hl hτ _ _)]
  linarith only [he,mul_le_mul_of_nonneg_right
    (measureReal_le_one (μ := fieldPairLaw ν) (s := someExchange τ N E₁ L₁ D₁)) hε]

theorem local_exchange_bound (hν : ScaledModel ν ρ) (hτ : StrictMono τ)
    (hN : 0 < N) (hK : 0 ≤ K)
    (hf : (ν : Measure RationalField).real {X | ¬ LinearEnvelope X (τ 0) (τ N) K} ≤ ε)
    (B : ℝ) (hL : IsClosed L) (S : Finset (Fin N)) :
    (fieldPairLaw ν).real (exchangeRoute τ S (closedBall 0 B) L (-(K*(1+B+B)))) ≤ ε := by
  rw [Measure.real,exchangeRoute_probability hν.2.2.2.1 hτ (isCompact_closedBall _ _) hL]
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)) hf
  filter_upwards [hν.1] with X hX
  exact fun hr he => no_low_route hX.1 hτ hN he hK B L hr

end FPP3
