module

public import FPP3.Braids.StrictRivals
public import FPP3.Braids.CapBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An excluded winner forces a nearby disjoint prefix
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


theorem familyGate_excluded (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (hx : ‖x‖ ≤ R) (he : x ∉ familyGate X ℓ p q a c₀ R d₀) :
    ∃ y, dist x y < d₀/2 ∧ c₀ < entranceDelay X ℓ p q a y := by
  by_contra! h
  exact he ((entranceGate_iff (entranceDelay_continuous hX hℓ p q a)).mpr
    ⟨hx,fun y hy => h y (by rwa [dist_comm])⟩)

theorem ControlledWindow.excluded (hu : ControlledWindow X ℓ a b R d₀ B)
    (hw : FreeNear X ℓ p 0 w)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hp : ‖p‖ ≤ R) (hx : ‖w a‖ ≤ R) (hc : freeMinimum X ℓ p - freeMinimum X ℓ q < c₀)
    (he : w a ∉ familyGate X ℓ p q a c₀ R d₀) :
    |c₀| ≤ ℓ * dist p q ∧
    c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q) ≤ B/50 ∧
    ∃ w', dist (w a) (w' a) < d₀/2 ∧ FreeNear X ℓ q (B/50) w' ∧
      Disjoint (trackGraph 0 a w) (trackGraph 0 a w') := by
  obtain ⟨y,hy,hy'⟩ := familyGate_excluded hX.2.1 (zero_le_one.trans hℓ) hx he
  have hd : dist (w a) y ≤ d₀ := by linarith only [hy,dist_nonneg (x:=w a) (y:=y)]
  obtain ⟨hv,z,hz,hz',hg⟩ :=
    hw.rival hX h hℓ ha hc hy' ((hu.2 _ hx).2 y hd p hp)
  have ht := entranceDelay_abs hX.1 hX.2.1 (zero_le_one.trans hℓ) p q (w a) ha.1
  have ht' := entranceDelay_abs hX.1 hX.2.1 (zero_le_one.trans hℓ) p q y ha.1
  exact ⟨abs_le.mpr ⟨le_trans (abs_le.mp ht).1 (hw.strict hX h hℓ ha hc).le,
    hy'.le.trans (abs_le.mp ht').2⟩,hv,z,by rwa [hz],hz',hg⟩

end FPP3
