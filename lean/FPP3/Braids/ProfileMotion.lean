module

public import FPP3.Braids.ProfileConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Motion at each prescribed profile endpoint and the departure event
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


theorem Arrives.motion (hw : Arrives X ℓ p a x w) (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n) :
    ∀ t ∈ Icc (0:ℚ) a, (a:ℝ)-t ≤ dyadicSize k → dist x (w t) ≤ arcMotion k v := by
  have hh : TracksIn 0 a B w := fun t hu => (hw.radius hr h hK hℓ ht hx t hu).trans hB
  have hl := zero_le_one.trans hℓ
  have hm := ((hw.pricedArc hr.1 hr.2.1 hl hv).motion hb (hl.trans hv) le_rfl ht.2 hh hk).2
  rwa [hw.1] at hm

theorem Departs.motion (hw : Departs X a x w) (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n) :
    ∀ t ∈ Icc a (1:ℚ), (t:ℝ)-a ≤ dyadicSize k → dist x (w t) ≤ arcMotion k v := by
  have hh : TracksIn a 1 B w := fun t hu => (hw.radius hr h hK hℓ ht hx p t hu).trans hB
  have hl := (zero_le_one.trans hℓ).trans hv
  have hm := ((hw.pricedArc hr.1 hr.2.1 hl).motion hb hl ht.1 le_rfl hh hk).1
  rwa [hw.1] at hm

theorem departure_control (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (ht' : b ≤ 1) (hs : (b:ℝ)-a ≤ dyadicSize k) (hd : arcMotion k v ≤ d₀/8) :
    DepartureControl X a b R d₀ := by
  intro x hx w hw t hu
  have he : (t:ℝ) ≤ b := by exact_mod_cast hu.2
  exact (hw.motion hr h hK hℓ ht hx hB hb hv hk t ⟨hu.1,hu.2.trans ht'⟩
    ((sub_le_sub he le_rfl).trans hs)).trans hd

end FPP3
