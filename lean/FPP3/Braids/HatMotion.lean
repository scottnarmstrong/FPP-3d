module

public import FPP3.Braids.GateAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic truncation level for moving paths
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem DepartureControl.hat_abs
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hw : Departs X (hatTime N (j-1)) (w (hatTime N (j-1))) w)
    (hx : ‖w (hatTime N (j-1))‖ ≤ R) (ℓ : ℝ) (p : BraidSpace) :
    |hatDot N j ℓ p e₀ w| ≤ (N:ℝ)*d₀ := by
  let a := hatTime N (j-1)
  let b := hatTime N (j+1)
  have hc := hatTime_cut hN hj
  have hh := hd _ hx _ hw
  have hu (k : ℕ) (hk : hatTime N k ∈ Icc a b) (hk' : hatTime N (k-1) ∈ Icc a b) :
      |hatFlux N k e₀ w| ≤ (N:ℝ)*(d₀/2) := by
    rw [hatFlux,abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
    refine mul_le_mul_of_nonneg_left ((abs_real_inner_le_norm _ _).trans ?_) (Nat.cast_nonneg _)
    rw [he,mul_one,← dist_eq_norm]
    have ht := dist_triangle (w (hatTime N k)) (w a) (w (hatTime N (k-1)))
    rw [dist_comm _ (w a)] at ht
    have ht₁ := hh _ hk
    have ht₂ := hh _ hk'
    linarith only [ht,ht₁,ht₂,dist_nonneg (x:=w a) (y:=w (hatTime N k))]
  have hm : hatTime N j ∈ Icc a b := ⟨hc.1,hc.2.1⟩
  have hl := hu j hm (left_mem_Icc.mpr hc.2.2.le)
  have hr := hu (j+1) (right_mem_Icc.mpr hc.2.2.le) (by simpa using hm)
  rw [hatDot,ite_eq_right hj'.ne',zero_add]
  exact (abs_sub _ _).trans ((add_le_add hl hr).trans_eq (by ring))

theorem DepartureControl.family_abs
    (hd : DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀)
    (hX : RegularField X) (hℓ : 0 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (he : ‖e₀‖ = 1) (hd₀ : 0 ≤ d₀) (p q : BraidSpace) (c₀ : ℝ) :
    |familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ X| ≤ (N:ℝ)*d₀ := by
  simp only [familySlope,gateSlope,one_mul]
  refine gateStatistic_abs (by positivity) (fun w hw => ?_)
  exact hd.hat_abs hN hj hj' he (hw.profiles hX.1 hX.2.1 hℓ (hatTime_mem hN _)
    (familyGate_compact _ _ _ _ _ _ _ _)).2 hw.2.1.1 ℓ p

end FPP3
