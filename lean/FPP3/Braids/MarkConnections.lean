module

public import FPP3.Braids.CaughtPosition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reaching and leaving the conditioned crossing
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


theorem FieldLe.price (h : FieldLe X Y) (hab : a < b) (x y : BraidSpace) :
    rationalCost X a b x y ≤ rationalCost Y a b x y := by
  rw [rationalCost_apply _ hab,rationalCost_apply _ hab]
  exact h _ _

theorem kinetic_connector (hr : 0 < u) (hQ : 0 < Q) (hW : W^2 = u*Q)
    (ht : u ≤ v) (hd : dist x y ≤ B*W) : kinetic v x y ≤ B^2*Q/2 := by
  have hp := hr.trans_le ht
  rw [kinetic,div_le_iff₀ (by positivity)]
  have he := pow_le_pow_left₀ dist_nonneg hd 2
  rw [mul_pow,hW] at he
  linarith only [he,mul_le_mul_of_nonneg_left ht (mul_nonneg (sq_nonneg B) hQ.le)]

theorem LoweredBand.connections (h : LoweredBand Y Z₀ a b z R U V F J P₀)
    (he : CylinderError Y s t z M C)
    (hr : 0 < u) (hQ : 0 < Q) (hW : W^2 = u*Q)
    (hs : u ≤ (a:ℝ)-s) (ht : u ≤ (t:ℝ)-b) (hB : B*W ≤ M)
    (hx : dist x z ≤ B*W) (hy : dist y z ≤ B*W) :
    rationalCost Z₀ s t x y ≤ -P₀ + 2*C + B^2*Q := by
  obtain ⟨_,hz,hg,_,_,_,hl,hc⟩ := h
  have hl' : s < a := by exact_mod_cast sub_pos.mp (hr.trans_le hs)
  have hu' : b < t := by exact_mod_cast sub_pos.mp (hr.trans_le ht)
  have hM : dist z z ≤ M := by rw [dist_self]; exact dist_nonneg.trans (hx.trans hB)
  have hh := rationalCost_three hz.1.1 hl' hg.1 hu' x y z z
  have h₁ := (hl.price hl' x z).trans (he.upper le_rfl hl' (hg.1.le.trans hu'.le)
    (hx.trans hB) hM)
  have h₂ := (hl.price hu' z y).trans (he.upper (hl'.le.trans hg.1.le) hu' le_rfl
    hM (hy.trans hB))
  rw [dist_comm] at hy
  linarith only [hh,h₁,h₂,hc,kinetic_connector hr hQ hW hs hx,kinetic_connector hr hQ hW ht hy]

def returnTime (r : ℚ) (y : MarkCenter) := centerTime r y-3*r

theorem markStart_eq (hy : centerValid r y₀) :
    markStart r y₀ = centerTime r y₀-12*r :=
  max_eq_right (sub_nonneg.mpr hy.1)

theorem returnTime_mem (hr : 0 < r) (hy : centerValid r y₀) :
    returnTime r y₀ ∈ Ioc (markStart r y₀) (markStop r y₀) := by
  rw [markStart_eq hy,returnTime,markStop]
  exact ⟨by linarith only [hr],le_min (by linarith only [hr,hy.2]) (by linarith only [hr])⟩

theorem mark_durations (hr : 0 < r) (hy : centerValid r y₀) :
    (r:ℝ) ≤ (innerStart r y₀:ℝ)-markStart r y₀ ∧
    (r:ℝ) ≤ (returnTime r y₀:ℝ)-innerStop r y₀ := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  rw [markStart_eq hy,innerStart_eq,innerStop_eq,returnTime]
  push_cast
  constructor <;> linarith only [hp]

end FPP3
