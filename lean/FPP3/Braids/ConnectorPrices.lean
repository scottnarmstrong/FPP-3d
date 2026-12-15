module

public import FPP3.Braids.NodePrices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Connector charges for a block of length between three and four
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

noncomputable def lowerCharge (K B : ℝ) : ℝ := K*(1+(B+1)+(B+1))

noncomputable def connectorCharge (K T : ℝ) : ℝ :=
  2*T^2 + K*(1+T+T)

noncomputable def distantTarget (K B T : ℝ) : ℝ :=
  -1 - 3*lowerCharge K B - 2*connectorCharge K T

noncomputable def blockNodePrice (b : ℚ) (S : Finset (Fin N))
    (V : RationalField × RationalField) (x y : BraidSpace) (w : ℕ → BraidSpace) : ℝ :=
  rationalCost V.1 0 1 x (w 0) +
    nodePrice (uniformTimes 1 2 N) (exchangeFields S V) w +
      rationalCost V.1 2 b (w N) y

def NodeOpportunity (b : ℚ) (N : ℕ) (B : ℝ) (V : RationalField × RationalField) : Prop :=
  ∃ S : Finset (Fin N), ∀ x y : BraidSpace, ‖x‖ ≤ B → ‖y‖ ≤ B →
    ∀ w : ℕ → BraidSpace, (∀ j ≤ N, ‖w j‖ ≤ B) →
      ∃ z : ℕ → BraidSpace, blockNodePrice b S V x y z + 1 ≤ blockNodePrice b S V x y w

theorem LinearEnvelope.connector (h : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (ht : 1 ≤ (b:ℝ)-a) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) :
    rationalCost X a b x y ≤ connectorCharge K H := by
  have hh : a < b := by exact_mod_cast (show (a:ℝ) < b by linarith)
  have he := (abs_le.mp (h a b le_rfl hh le_rfl x y)).2
  unfold rationalError at he
  have hf := kinetic_window zero_lt_one ht hx hy
  rw [div_one] at hf
  unfold connectorCharge
  linarith only [hf,he,mul_le_mul_of_nonneg_left hx hK,mul_le_mul_of_nonneg_left hy hK]

theorem local_connectors (h : LinearEnvelope X 0 b K) (hK : 0 ≤ K)
    (hb : 3 ≤ b) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B)
    (hz : ‖z‖ ≤ B) (hp : ‖p‖ ≤ B) :
    -(lowerCharge K B) ≤ rationalCost X 0 1 x z ∧
    -(lowerCharge K B) ≤ rationalCost X 2 b p y := by
  have he (v : BraidSpace) (hv : ‖v‖ ≤ B) : v ∈ closedBall 0 (B+1) := by
    rw [mem_closedBall,dist_zero_right]
    exact hv.trans (le_add_of_nonneg_right zero_le_one)
  exact ⟨(h.restrict le_rfl (by linarith : (1:ℚ) ≤ b)).lower_ball hK zero_lt_one (he _ hx) (he _ hz),
    (h.restrict (by norm_num : (0:ℚ) ≤ 2) le_rfl).lower_ball hK (by linarith) (he _ hp) (he _ hy)⟩

theorem distant_connectors (h : LinearEnvelope X 0 b K) (hK : 0 ≤ K)
    (hb : 3 ≤ b) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hp : ‖p‖ ≤ H) :
    rationalCost X 0 1 x p ≤ connectorCharge K H ∧
      rationalCost X 2 b p y ≤ connectorCharge K H := by
  have ht : (3:ℝ) ≤ b := by exact_mod_cast hb
  exact ⟨(h.restrict le_rfl (by linarith : (1:ℚ) ≤ b)).connector hK (by norm_num) hx hp,
    (h.restrict (by norm_num : (0:ℚ) ≤ 2) le_rfl).connector hK
      (by push_cast; linarith) hp hy⟩

end FPP3
