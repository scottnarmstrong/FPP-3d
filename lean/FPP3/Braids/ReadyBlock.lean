module

public import FPP3.Braids.ConnectorPrices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A measurable block test giving a unit gain for every local node list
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

def readyBlock (N : ℕ) (K B R : ℝ) (p : BraidSpace) (b : ℚ) :
    Set (RationalField × RationalField) :=
  bestExchange (uniformTimes 1 2 N) N (closedBall p R) (closedBall 0 (B+1))
    {(p,p)} univ (distantTarget K B (max B ‖p‖)) (-lowerCharge K B) ∩
    {V | LinearEnvelope V.1 0 b K ∧ LinearEnvelope V.2 0 b K}

theorem readyBlock_measurable (hN : 0 < N) (K B R : ℝ) (p : BraidSpace) (b : ℚ) :
    MeasurableSet (readyBlock N K B R p b) := by
  refine (bestExchange_measurable (isCompact_closedBall _ _) (isCompact_closedBall _ _)
    isClosed_singleton isClosed_univ (uniformTimes_strict (by norm_num : (1:ℚ)<2) hN) _ _ _).inter ?_
  exact (measurable_fst (linearEnvelope_closed _ _ _).measurableSet).inter
    (measurable_snd (linearEnvelope_closed _ _ _).measurableSet)

theorem exchangeFields_regular (h₁ : RegularField V.1) (h₂ : RegularField V.2)
    (S : Finset (Fin N)) (i : Fin N) : RegularField (exchangeFields S V i) := by
  by_cases hi : i ∈ S
  · simpa only [exchangeFields,ite_eq_left hi] using h₂
  simpa only [exchangeFields,ite_eq_right hi] using h₁

theorem readyBlock_gain (hN : 0 < N) (hm : 2*K*(5+6*B)+1 ≤ (N:ℝ))
    (hK : 0 ≤ K) (hb : 3 ≤ b) (h₁ : RegularField V.1) (h₂ : RegularField V.2)
    (h : V ∈ readyBlock N K B R p b) : NodeOpportunity b N B V := by
  obtain ⟨he,hX,hY⟩ := h
  obtain ⟨S,hr,hl⟩ := mem_iUnion.mp he
  have ht := uniformTimes_strict (by norm_num : (1:ℚ)<2) hN
  obtain ⟨z,hz,hz'⟩ := rowRoute_nodes ht hr
  have hp : z 0 = p ∧ z N = p := Prod.mk.inj (mem_singleton_iff.mp hz)
  have hg (i : Fin N) : LinearEnvelope (exchangeFields S V i) 1 2 K := by
    by_cases hi : i ∈ S
    · rw [exchangeFields,ite_eq_left hi]
      exact hY.restrict (by norm_num) (by linarith)
    rw [exchangeFields,ite_eq_right hi]
    exact hX.restrict (by norm_num) (by linarith)
  refine ⟨S,?_⟩
  intro x y hx hy w hw
  have hm' := uniform_local_price hN hm hK (exchangeFields_regular h₁ h₂ S) hg hl hw
  obtain ⟨hx',hy'⟩ := local_connectors hX hK hb hx hy (hw 0 (Nat.zero_le _)) (hw N le_rfl)
  obtain ⟨hx'',hy''⟩ := distant_connectors hX hK hb (hx.trans (le_max_left _ ‖p‖))
    (hy.trans (le_max_left _ ‖p‖)) (le_max_right B ‖p‖)
  refine ⟨z,?_⟩
  rw [blockNodePrice,blockNodePrice,hp.1,hp.2]
  unfold distantTarget at hz'
  linarith only [hm',hx',hy',hx'',hy'',hz']

end FPP3
