module

public import FPP3.Braids.ExchangeGrid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Obtaining the first crossing with uniformly high probability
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

theorem linear_unit_crossing (hX : RegularField X) (hK : 0 ≤ K)
    (h : LinearEnvelope X 0 1 K) :
    X ∈ ballCrossing 0 1 (confinementRadius 1 K 0 K) K := by
  have he := (abs_le.mp (h 0 1 le_rfl zero_lt_one le_rfl 0 0)).2
  simp only [rationalError,rationalCost_apply _ zero_lt_one,kinetic,dist_self,
    zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,norm_zero,add_zero,mul_one] at he
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX.1 zero_lt_one 0 0 K).mp he
  refine (confinedCrossing_iff hX.2.1 zero_le_one).mpr ⟨w,hw,hw',?_,ha⟩
  intro t ht
  rw [mem_closedBall,dist_zero_right]
  exact action_confinement h hK zero_le_one (by norm_num) ht (by rw [hw,norm_zero]) ha

theorem unit_crossing_failure (hρ : 0 < ρ) (hr : ρ ≤ 1) (hδ : 0 < δ) :
    ∃ B C : ℝ, 0 ≤ B ∧ 0 ≤ C ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      (ν : Measure RationalField).real (ballCrossing 0 1 B C)ᶜ ≤ δ := by
  obtain ⟨K,hK,hh⟩ := linear_window_tail hρ hr hδ
  refine ⟨_,K,confinementRadius_nonneg zero_le_one hK le_rfl K,hK,?_⟩
  intro ν hν
  have he := hh ν hν 0
  rw [zero_add] at he
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)) he
  filter_upwards [hν.1] with X hX
  exact fun hn h => hn (linear_unit_crossing hX hK h)

theorem exchange_baseline (hν : ScaledModel ν ρ)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (hN : 0 < N) (o : ℚ) (p : BraidSpace) (B C D R : ℝ)
    (hh : (fieldPairLaw (stretchLaw ν hu W Q)).real
      (someExchange (uniformTimes 0 u⁻¹ N) N (closedBall 0 (R/W)) {(0,0)} (D/Q))ᶜ ≤
      exp (-(p₁*N/8)) + (18*exp (-(N:ℝ)) +
        (stretchLaw ν hu W Q : Measure RationalField).real
          (ballCrossing 0 u⁻¹ (B/W) (C/Q))ᶜ)) :
    (fieldPairLaw ν).real (someExchange (uniformTimes o (o+1) N) N
      (closedBall p R) {(p,p)} D)ᶜ ≤ exp (-(p₁*N/8)) + (18*exp (-(N:ℝ)) +
        (ν : Measure RationalField).real (ballCrossing 0 1 B C)ᶜ) :=
  (unit_exchange_return hν hu hW hQ hN o p R D).trans
    (hh.trans (add_le_add le_rfl (add_le_add le_rfl (shrink_crossing_failure hν hu hW hQ hU B C))))

end FPP3
