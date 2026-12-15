module

public import FPP3.Braids.TransformedRoutes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Returning the exchange test to the units of the larger field
-/

public section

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
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem ae_field_pair (hν : ScaledModel ν ρ) :
    ∀ᵐ V ∂fieldPairLaw ν, RegularField V.1 ∧ RegularField V.2 := by
  have h₁ : MeasurePreserving Prod.fst (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_fst
  have h₂ : MeasurePreserving Prod.snd (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_snd
  exact (h₁.quasiMeasurePreserving.ae hν.1).and (h₂.quasiMeasurePreserving.ae hν.1)

theorem transport_exchange {f : RationalField → RationalField}
    (hν : ScaledModel ν ρ)
    (hf : MeasurePreserving f (ν : Measure RationalField) (ν' : Measure RationalField))
    (hτ : StrictMono τ) (hE : IsCompact E) (hL : IsClosed L)
    (h : ∀ F : Fin N → RationalField, (∀ i, GlobalEnvelope (F i)) →
      rowRoute τ E L D (fun i => f (F i)) → rowRoute υ E₁ L₁ D₁ F) :
    (fieldPairLaw ν).real (someExchange υ N E₁ L₁ D₁)ᶜ ≤
      (fieldPairLaw ν').real (someExchange τ N E L D)ᶜ := by
  have hh : MeasurePreserving (Prod.map f f) (fieldPairLaw ν) (fieldPairLaw ν') := hf.prod hf
  rw [measureReal_def,measureReal_def,← hh.measure_preimage
    (someExchange_measurable hE hL hτ N D).compl.nullMeasurableSet]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [ae_field_pair hν] with V hV
  intro hn
  change Prod.map f f V ∉ someExchange τ N E L D
  intro hv
  obtain ⟨S,hs⟩ := mem_iUnion.mp hv
  change rowRoute τ E L D (exchangeFields S (Prod.map f f V)) at hs
  rw [exchangeFields_map] at hs
  exact hn (mem_iUnion.mpr ⟨S,h _ (exchangeFields_global hV.1.2.1 hV.2.2.1 S) hs⟩)

theorem stretch_exchange (hν : ScaledModel ν ρ) (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hτ : StrictMono τ) (N : ℕ) (B D : ℝ) :
    (fieldPairLaw ν).real (someExchange (fun j => u*τ j) N
      (closedBall 0 (W*B)) {(0,0)} (Q*D))ᶜ ≤
      (fieldPairLaw (stretchLaw ν hu W Q)).real
        (someExchange τ N (closedBall 0 B) {(0,0)} D)ᶜ :=
  transport_exchange hν (stretch_preserving ν hu W Q) hτ (isCompact_closedBall _ _)
    isClosed_singleton fun _ hF => stretched_route hu hW hQ hτ hF

theorem translate_exchange (hν : ScaledModel ν ρ)
    (hτ : StrictMono τ) (N : ℕ) (B D : ℝ) (o : ℚ) (p : BraidSpace) :
    (fieldPairLaw ν).real (someExchange (fun j => τ j+o) N
      (closedBall p B) {(p,p)} D)ᶜ ≤
      (fieldPairLaw ν).real (someExchange τ N (closedBall 0 B) {(0,0)} D)ᶜ :=
  transport_exchange hν (hν.2.1 o p) hτ (isCompact_closedBall _ _)
    isClosed_singleton fun _ hF => translated_route hτ hF

end FPP3
