module

public import FPP3.Braids.BandRestore
public import FPP3.Braids.IncomingVisit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restoration estimate in the selected shell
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}


theorem RegularScale.fresh (h : RegularScale ν X ℓ r t z L₀)
    (hν : MomentLimit ν) (hL : 0 ≤ L₀) (hR : 1 ≤ R)
    (ha : -2 ≤ localTime r t a) (hb : localTime r t b ≤ 0) :
    FreshBand X a b (closedBall z (R*localWidth ν r)) r (localErrorBound L₀ 13 R)
      (localGauge ν r) := by
  have hr := h.choose
  obtain ⟨hu,_,_,hc,_,_,hh,_⟩ := h.past hr
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hu
  have hQ := localGauge_pos hν hp hu
  have he (x : BraidSpace) (hx : x ∈ closedBall z (R*localWidth ν r)) :
      ‖localPoint (localWidth ν r) z x‖ ≤ R := by
    rw [localPoint_norm hW]
    exact (div_le_iff₀ hW).mpr (mem_closedBall.mp hx)
  intro s o hs hso ho x hx y hy
  have hm := localTime_strict hr t
  have hg := hh.sub (ha.trans (hm.monotone hs)) ((hm.monotone ho).trans hb)
  have hf := hc _ _ _ hg (hm hso) R hR _ _ (he x hx) (he y hy)
  rw [stepSpan_localTime] at hf
  rw [boxField_error hr hW hQ (localWidth_sq hν hp hu) t z X hso]
  refine mul_le_mul_of_nonneg_right (hf.trans ?_) hQ.le
  have ht := stepSpan_nonneg hr hso.le
  have hd := Real.rpow_le_rpow (le_min zero_le_one ht) (min_le_right 1 _)
    (by norm_num : (0:ℝ) ≤ 1/10)
  unfold localErrorBound shellTime
  rw [mul_right_comm _ _ (R^((1:ℝ)/100))]
  exact mul_le_mul_of_nonneg_left hd (localErrorBound_nonneg hL (by norm_num)
    (zero_le_one.trans hR))

noncomputable def restoreFactor (L M D₄ : ℝ) : ℝ :=
  M + localErrorBound L 13 (2*D₄)

theorem restoreFactor_nonneg (hL : 0 ≤ L₀) (hM : 0 ≤ M) (hD : 1 ≤ D₄) :
    0 ≤ restoreFactor L₀ M D₄ :=
  add_nonneg hM (localErrorBound_nonneg hL (by norm_num) (by linarith))

theorem BandChange.restore
    (h : BandChange X Y Z₁ a b z (D₄*localWidth ν r) r M (localGauge ν r)
      x₀ y₀ S₀ H δ η ε ω)
    (hX : TypicalField X) (hν : MomentLimit ν) (hc : RegularScale ν X ℓ r t z L₀)
    (hL : 0 ≤ L₀) (hM : 0 ≤ M) (hD : 1 ≤ D₄) (hab : a < b)
    (ha : -2 ≤ localTime r t a) (hb : localTime r t b ≤ 0) :
    BandRestore Y X a b r (restoreFactor L₀ M D₄) (localGauge ν r) := by
  have hr := hc.choose
  have hu := (hc.past hr).1
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hu
  have hQ := localGauge_pos hν hp hu
  have hA : CylinderAgreement X Y a b z (2*(D₄*localWidth ν r)) := by
    refine ⟨hab,by positivity,hX.1,h.1.1,h.2.1,?_⟩
    rw [mul_div_cancel_left₀ _ (by norm_num : (2:ℝ) ≠ 0)]
    exact h.2.2.1
  refine hA.symm.restore_band hr hQ.le hM
    (localErrorBound_nonneg hL (by norm_num) (by linarith)) h.2.2.2.1 ?_
  rw [← mul_assoc]
  exact hc.fresh hν hL (by linarith) ha hb

end FPP3
