module

public import FPP3.Braids.BlockFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform finite exchange list and a uniform gain on the subdivision nodes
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
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

def ExchangeTest (ν : ProbabilityMeasure RationalField) (N : ℕ) (B δ : ℝ) : Prop :=
  0 < N ∧ ∃ (K R : ℝ) (p : BraidSpace), 0 ≤ K ∧ 2*K*(5+6*B)+1 ≤ (N:ℝ) ∧
    ∀ b : ℚ, b ∈ Icc (3:ℚ) 4 → (fieldPairLaw ν).real (readyBlock N K B R p b)ᶜ ≤ δ

theorem uniform_exchange (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (B : ℝ) (hδ : 0 < δ) :
    ∃ M : ℕ, ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∃ N : ℕ, N ≤ M ∧ ExchangeTest ν N B δ := by
  have he : 0 < δ/4 := by positivity
  obtain ⟨K,hK,hl⟩ := linear_envelope_tail hρ (by linarith : ρ ≤ 1) he 4
  obtain ⟨R,_,hh⟩ := remote_exchange hρ hr he
  obtain ⟨p,hp⟩ := remote_center B R
  obtain ⟨M,hm⟩ := hh (distantTarget K B (max B ‖p‖)) (2*K*(5+6*B)+1)
  refine ⟨M,?_⟩
  intro ν hν
  obtain ⟨N,hN,hM,h₀,h₁⟩ := hm ν hν
  refine ⟨N,hM,hN,K,R,p,hK,h₀,?_⟩
  intro b hb
  have hf : (ν : Measure RationalField).real {X | ¬ LinearEnvelope X 0 b K} ≤ δ/4 := by
    refine (measureReal_mono ?_).trans (hl _ (hν.scaled hr) 0)
    exact fun _ hn h => hn (h.restrict le_rfl (by simpa using hb.2))
  have hg := h₁ 1 p
  norm_num only [show (1:ℚ)+1 = 2 by norm_num] at hg
  exact (readyBlock_failure hν hr hN hb.1 hK he.le hp hf hg).trans_eq (by ring)

theorem ExchangeTest.node_failure (h : ExchangeTest ν N B δ)
    (hν : ScaledModel ν ρ) (hb : b ∈ Icc (3:ℚ) 4) :
    (fieldPairLaw ν).real {V | ¬ NodeOpportunity b N B V} ≤ δ := by
  obtain ⟨hN,K,R,p,hK,hn,hh⟩ := h
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans (hh _ hb)
  filter_upwards [ae_field_pair hν] with V hV
  exact fun hv hp => hv (readyBlock_gain hN hn hK hb.1 hV.1 hV.2 hp)

end FPP3
