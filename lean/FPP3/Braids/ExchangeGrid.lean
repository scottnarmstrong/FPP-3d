module

public import FPP3.Braids.ExchangeTransport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An equally spaced subdivision shared by all exchanges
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

theorem exchange_grid (hu : 0 < u) (hu' : (u:ℝ) ≤ 1) :
    ∃ N : ℕ, 0 < N ∧ (N:ℝ) ≤ 1/(u:ℝ) ∧ 1/2 ≤ (N:ℝ)*u ∧
      ShortBlocks (uniformTimes 0 u⁻¹ N) N := by
  obtain ⟨N,hN,ht,_,hl,hf⟩ := duration_packing hu hu'
  refine ⟨N,hN,hf,hl,uniformTimes_strict (inv_pos.mpr hu) hN,?_⟩
  intro j _
  rw [uniformTimes_step,sub_zero]
  have hp : (0:ℚ) < N := by exact_mod_cast hN
  have he : (1:ℚ)/2 ≤ (N:ℚ)*u := by
    apply (Rat.cast_le (K := ℝ)).mp
    push_cast
    exact hl
  constructor
  · rw [one_le_div hp,← one_div,le_div_iff₀ hu]
    exact ht
  rw [div_le_iff₀ hp,← one_div,div_le_iff₀ hu]
  linarith only [he]

theorem uniformTimes_stretch (hu : 0 < u) (N : ℕ) :
    (fun j => u * uniformTimes 0 u⁻¹ N j) = uniformTimes 0 1 N := by
  funext j
  simp only [uniformTimes,sub_zero,zero_add]
  rw [mul_left_comm,← mul_div_assoc,mul_inv_cancel₀ hu.ne']

theorem uniformTimes_translate (N : ℕ) (o : ℚ) :
    (fun j => uniformTimes 0 1 N j + o) = uniformTimes o (o+1) N := by
  funext j
  simp only [uniformTimes,sub_zero,zero_add,add_sub_cancel_left]
  exact add_comm _ _

theorem unit_exchange_return (hν : ScaledModel ν ρ)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hN : 0 < N)
    (o : ℚ) (p : BraidSpace) (B D : ℝ) :
    (fieldPairLaw ν).real (someExchange (uniformTimes o (o+1) N) N
      (closedBall p B) {(p,p)} D)ᶜ ≤
      (fieldPairLaw (stretchLaw ν hu W Q)).real
        (someExchange (uniformTimes 0 u⁻¹ N) N (closedBall 0 (B/W)) {(0,0)} (D/Q))ᶜ := by
  have ht := translate_exchange hν (uniformTimes_strict zero_lt_one hN) N B D o p
  have hs := stretch_exchange hν hu hW hQ
    (uniformTimes_strict (inv_pos.mpr hu) hN) N (B/W) (D/Q)
  rw [uniformTimes_translate] at ht
  rw [uniformTimes_stretch hu,mul_div_cancel₀ _ hW.ne',mul_div_cancel₀ _ hQ.ne'] at hs
  exact ht.trans hs

end FPP3
