module

public import FPP3.Braids.StretchConfined
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring routes through a fixed sequence of transformed slabs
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

theorem stretched_route (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hτ : StrictMono τ) (hF : ∀ i, GlobalEnvelope (F i))
    (h : rowRoute τ (closedBall 0 B) {(0,0)} D (fun i => stretchField hu W Q (F i))) :
    rowRoute (fun j => u*τ j) (closedBall 0 (W*B)) {(0,0)} (Q*D) F := by
  obtain ⟨w,c,hw,hl,hc,he⟩ := h
  have he' : w 0 = 0 ∧ w N = 0 := Prod.mk.inj (mem_singleton_iff.mp hl)
  refine ⟨fun j => W • w j,fun i => Q*c i,fun j => stretched_ball hW (hw j),?_,?_,?_⟩
  · simp [he'.1,he'.2]
  · rw [← Finset.mul_sum]
    exact mul_lt_mul_of_pos_left hc hQ
  exact fun i => stretched_confined hu hW hQ (hF i) (hτ (Nat.lt_succ_self _)).le (he i)

theorem translated_route (hτ : StrictMono τ) (hF : ∀ i, GlobalEnvelope (F i))
    (h : rowRoute τ (closedBall 0 B) {(0,0)} D (fun i => translateRational o p (F i))) :
    rowRoute (fun j => τ j+o) (closedBall p B) {(p,p)} D F := by
  obtain ⟨w,c,hw,hl,hc,he⟩ := h
  have he' : w 0 = 0 ∧ w N = 0 := Prod.mk.inj (mem_singleton_iff.mp hl)
  refine ⟨fun j => w j+p,c,?_,?_,hc,?_⟩
  · intro j
    simpa only [mem_closedBall,dist_eq_norm,add_sub_cancel_right,sub_zero] using hw j
  · simp [he'.1,he'.2]
  exact fun i => translated_confined (hF i) (hτ (Nat.lt_succ_self _)).le (he i)

theorem exchangeFields_map (S : Finset (Fin N)) (V : RationalField × RationalField)
    (f : RationalField → RationalField) :
    exchangeFields S (Prod.map f f V) = fun i => f (exchangeFields S V i) := by
  funext i
  by_cases hi : i ∈ S <;> simp [exchangeFields,hi]

theorem exchangeFields_global (h₁ : GlobalEnvelope V.1) (h₂ : GlobalEnvelope V.2)
    (S : Finset (Fin N)) (i : Fin N) : GlobalEnvelope (exchangeFields S V i) := by
  by_cases hi : i ∈ S
  · simpa only [exchangeFields,ite_eq_left hi] using h₂
  simpa only [exchangeFields,ite_eq_right hi] using h₁

end FPP3
