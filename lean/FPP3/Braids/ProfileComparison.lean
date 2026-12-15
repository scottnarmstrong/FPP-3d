module

public import FPP3.Braids.ProfileCutTimes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial and temporal variation of both profiles at a given dyadic resolution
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem compare_arrivals (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (hR : R ≤ B) (ht' : b ∈ Icc (0:ℚ) 1) (hy : ‖y‖ ≤ R) (hd : dist x y ≤ D)
    (hs : |(b:ℝ)-a| ≤ dyadicSize k/2) :
    arrivalPrice X ℓ p b y ≤ arrivalPrice X ℓ p a x + profileAllowance k v D := by
  rcases common_arrival_cut hs with ⟨ha,hb'⟩|⟨u,hu,ha,ha',ht₁,ht₂⟩
  · have hl := (short_arrival hr h hK hℓ ht hx hB hb hv hk hR ha).1
    have hu := (short_arrival hr h hK hℓ ht' hy hB hb hv hk hR hb').2
    have he := zero_le_one.trans hℓ
    have hp := (abs_le.mp (startPenalty_lipschitz he p x y)).1
    have hm := mul_le_mul hv hd dist_nonneg (he.trans hv)
    linarith only [hl,hu,hp,hm,profileAllowance_small k v D]
  exact compare_arrival_chords hr h hK hℓ ht hx hB hb hv hk hR ht' hy hd hu ha ha' ht₁ ht₂

theorem compare_departures (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (hR : R ≤ B) (ht' : b ∈ Icc (0:ℚ) 1) (hy : ‖y‖ ≤ R) (hd : dist x y ≤ D)
    (hs : |(b:ℝ)-a| ≤ dyadicSize k/2) :
    departurePrice X b y ≤ departurePrice X a x + profileAllowance k v D := by
  rcases common_departure_cut hs with ⟨ha,hb'⟩|⟨u,hu,ha,ha',ht₁,ht₂⟩
  · have hl := (abs_le.mp (short_departure hr h hK hℓ ht hx hB hb hk hR ha)).1
    have hu := (abs_le.mp (short_departure hr h hK hℓ ht' hy hB hb hk hR hb')).2
    have he := (zero_le_one.trans hℓ).trans hv
    have hm := mul_nonneg he (add_nonneg (dist_nonneg.trans hd) (arcMotion_nonneg k he))
    linarith only [hl,hu,hm,profileAllowance_small k v D]
  exact compare_departure_chords hr h hK hℓ ht hx hB hb hv hk hR ht' hy hd hu ha ha' ht₁ ht₂

theorem profile_comparison (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (hR : R ≤ B) (ht' : b ∈ Icc (0:ℚ) 1) (hy : ‖y‖ ≤ R) (hd : dist x y ≤ D)
    (hs : |(b:ℝ)-a| ≤ dyadicSize k/2) :
    |arrivalPrice X ℓ p a x - arrivalPrice X ℓ p b y| ≤ profileAllowance k v D ∧
    |departurePrice X a x - departurePrice X b y| ≤ profileAllowance k v D := by
  have hd' := (dist_comm y x).trans_le hd
  have hs' := (abs_sub_comm (a:ℝ) b).trans_le hs
  have hl := compare_arrivals hr h hK hℓ ht hx hB hb hv hk hR ht' hy hd hs
  have hl' := compare_arrivals hr h hK hℓ ht' hy hB hb hv hk hR ht hx hd' hs'
  have hu := compare_departures hr h hK hℓ ht hx hB hb hv hk hR ht' hy hd hs
  have hu' := compare_departures hr h hK hℓ ht' hy hB hb hv hk hR ht hx hd' hs'
  rw [abs_le,abs_le]
  exact ⟨⟨by linarith only [hl],by linarith only [hl']⟩,
    ⟨by linarith only [hu],by linarith only [hu']⟩⟩

end FPP3
