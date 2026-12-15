module

public import FPP3.Braids.BoundaryMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing spatial profiles by joining a common optimal chord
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


theorem compare_arrival_chords (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (hR : R ≤ B) (ht' : b ∈ Icc (0:ℚ) 1) (hy : ‖y‖ ≤ R) (hd : dist x y ≤ D)
    (hu : 0 ≤ u) (ha : u < a) (ha' : (a:ℝ)-u ≤ dyadicSize k)
    (ht₁ : dyadicSize k/2 ≤ (b:ℝ)-u) (ht₂ : (b:ℝ)-u ≤ dyadicSize k) :
    arrivalPrice X ℓ p b y ≤ arrivalPrice X ℓ p a x + profileAllowance k v D := by
  have h₀ := zero_le_one.trans hℓ
  have h₁ := h₀.trans hv
  have hl : u < b := by
    exact_mod_cast (show (u:ℝ) < b by linarith only [ht₁,dyadicSize_pos k])
  obtain ⟨w,hw⟩ := arrivalPrice_witness hr.1 hr.2.1 h₀ p x ht.1
  have hh := hw.motion hr h hK hℓ ht hx hB hb hv hk u ⟨hu,ha.le⟩ ha'
  have hc := (hw.radius hr h hK hℓ ht hx u ⟨hu,ha.le⟩).trans hB
  have hm := hw.segment hr.1 hr.2.1 h₀ hu ha le_rfl
  rw [hw.1] at hm
  have he := hb.lower hk hu ha.le ht.2 ha' hc (hx.trans hR)
  have hz : dist (w u) y ≤ D+arcMotion k v := by
    linarith only [dist_triangle (w u) x y,dist_comm (w u) x,hh,hd]
  have hg := hb.upper hk hu hl ht'.2 ht₁ ht₂ hc (hy.trans hR) hz
  have hp := arrivalPrice_chord hr.1 hr.2.1 h₀ p hu hl (w u) y
  linarith only [hm,he,hg,hp,profileAllowance_large k h₁ (dist_nonneg.trans hd)]

theorem compare_departure_chords (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (hR : R ≤ B) (ht' : b ∈ Icc (0:ℚ) 1) (hy : ‖y‖ ≤ R) (hd : dist x y ≤ D)
    (hu : u ≤ 1) (ha : a < u) (ha' : (u:ℝ)-a ≤ dyadicSize k)
    (ht₁ : dyadicSize k/2 ≤ (u:ℝ)-b) (ht₂ : (u:ℝ)-b ≤ dyadicSize k) :
    departurePrice X b y ≤ departurePrice X a x + profileAllowance k v D := by
  have h₁ := (zero_le_one.trans hℓ).trans hv
  have hl : b < u := by
    exact_mod_cast (show (b:ℝ) < u by linarith only [ht₁,dyadicSize_pos k])
  obtain ⟨w,hw⟩ := departurePrice_witness hr.1 hr.2.1 x ht.2
  have hh := hw.motion hr h hK hℓ ht hx hB hb hv hk u ⟨ha.le,hu⟩ ha'
  have hc := (hw.radius hr h hK hℓ ht hx p u ⟨ha.le,hu⟩).trans hB
  have hm := hw.segment hr.1 hr.2.1 le_rfl ha hu
  rw [hw.1] at hm
  have he := hb.lower hk ht.1 ha.le hu ha' (hx.trans hR) hc
  have hz : dist y (w u) ≤ D+arcMotion k v := by
    linarith only [dist_triangle y x (w u),dist_comm x y,hh,hd]
  have hg := hb.upper hk ht'.1 hl hu ht₁ ht₂ (hy.trans hR) hc hz
  have hp := departurePrice_chord hr.1 hr.2.1 hl hu y (w u)
  linarith only [hm,he,hg,hp,profileAllowance_large k h₁ (dist_nonneg.trans hd)]

end FPP3
