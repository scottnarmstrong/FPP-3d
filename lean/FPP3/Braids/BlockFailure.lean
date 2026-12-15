module

public import FPP3.Braids.ReadyBlock
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling the three local prices and the distant exchange simultaneously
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

theorem remote_center (B R : ℝ) :
    ∃ p : BraidSpace, ∀ x ∈ closedBall p R, ∀ y ∈ closedBall 0 (B+1), 3*1 < dist x y := by
  obtain ⟨z,hz⟩ := exists_ne (0 : BraidSpace)
  have he := norm_pos_iff.mpr hz
  let p := ((|R+B|+5)/‖z‖) • z
  have hp : dist p 0 = |R+B|+5 := by
    rw [dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_pos (by positivity),
      div_mul_cancel₀ _ he.ne']
  refine ⟨p,?_⟩
  intro x hx y hy
  rw [mem_closedBall,dist_comm] at hx
  rw [mem_closedBall] at hy
  linarith only [hx,hy,hp,le_abs_self (R+B),dist_triangle p x 0,dist_triangle x y 0]

theorem readyBlock_failure (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3)
    (hN : 0 < N) (hb : 3 ≤ b) (hK : 0 ≤ K) (hδ : 0 ≤ δ)
    (hd : ∀ x ∈ closedBall p R, ∀ y ∈ closedBall 0 (B+1), 3*1 < dist x y)
    (hf : (ν : Measure RationalField).real {X | ¬ LinearEnvelope X 0 b K} ≤ δ)
    (he : (fieldPairLaw ν).real (someExchange (uniformTimes 1 2 N) N
      (closedBall p R) {(p,p)} (distantTarget K B (max B ‖p‖)))ᶜ ≤ δ) :
    (fieldPairLaw ν).real (readyBlock N K B R p b)ᶜ ≤ 4*δ := by
  have ht := uniformTimes_strict (by norm_num : (1:ℚ)<2) hN
  have hh : (ν : Measure RationalField).real {X | ¬ LinearEnvelope X
      (uniformTimes 1 2 N 0) (uniformTimes 1 2 N N) K} ≤ δ := by
    rw [uniformTimes_zero,uniformTimes_end _ _ hN]
    refine (measureReal_mono ?_).trans hf
    exact fun _ hn h => hn (h.restrict zero_le_one (by linarith))
  have hs := bestExchange_failure (L₁ := {(p,p)}) (hν.spatial hr) zero_lt_one hd
    (isCompact_closedBall _ _) (isCompact_closedBall _ _) isClosed_singleton isClosed_univ ht hδ
    (local_exchange_bound (hν.scaled hr) ht hN hK hh (B+1) isClosed_univ)
    (distantTarget K B (max B ‖p‖))
  have hl := hs.trans (add_le_add he le_rfl)
  have hm := (linearEnvelope_closed 0 b K).measurableSet
  have h₁ : MeasurePreserving Prod.fst (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_fst
  have h₂ : MeasurePreserving Prod.snd (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_snd
  have hg := failure_pair (preserving_failure h₁ hm hf) (preserving_failure h₂ hm hf)
  rw [readyBlock,compl_inter]
  exact (measureReal_union_le _ _).trans ((add_le_add hl hg).trans_eq (by ring))

end FPP3
