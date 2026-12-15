module

public import FPP3.Braids.WinnerWindows
public import FPP3.Braids.SiteLocalization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two prefixes cannot be close at early times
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


theorem SiteReady.late (h : SiteReady X n ℓ d₀ B t s H)
    (hp : ‖p‖ ≤ t) (hq : ‖q‖ ≤ t) (hpq : s ≤ dist p q) (hs : 0 < s)
    (hd : d₀ ≤ s/16) (hb : B ≤ 1/4) (ha : a ∈ Icc (0:ℚ) 1)
    (hh : RivalPrefixes X ℓ p q a z (2*d₀) (4*B)) :
    H < (a:ℝ) := by
  by_contra! h₁
  obtain ⟨w,w',hw,hw',hx,hy,_⟩ := hh
  have ht : 4*B ≤ 1 := by linarith only [hb]
  have hl := (h.2.2.2 _ hp _ (hw.increase ht)).2 a ha h₁
  have hr := (h.2.2.2 _ hq _ (hw'.increase ht)).2 a ha h₁
  rw [dist_comm] at hl hy
  linarith only [hpq,hs,hd,hl,hr,hx,hy,dist_triangle p (w a) q,
    dist_triangle (w a) z q,dist_triangle z (w' a) q]

theorem SiteReady.active (h : SiteReady X n ℓ d₀ B t s H)
    (hw : UniqueFree X ℓ p w) (hw' : UniqueFree X ℓ q w')
    (hp : ‖p‖ ≤ t) (hq : ‖q‖ ≤ t) (hpq : s ≤ dist p q) (hs : 0 < s)
    (ht : t ≤ (2:ℝ)^n) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1)
    (hr : 0 < r) (hr' : r ≤ d₀) (hd : d₀ ≤ 1) (hd' : d₀ ≤ s/16)
    (hB : 0 ≤ B) (hB' : B ≤ 1/4)
    (hj : j ≤ 2^n) (hj' : 0 < j) {k : BraidLabel}
    (hu : 0 < siteMass (2^n) j ℓ p q e₀ ((2:ℝ)^n) d₀ B r w w' X k) :
    H < (hatTime (2^n) (j-1):ℝ) ∧ RivalPrefixes X ℓ p q (hatTime (2^n) (j-1))
      (labelPosition r k) (2*d₀) (4*B) := by
  have hn : 0 < (2:ℕ)^n := by positivity
  have hh := siteMass_rival (h.window hw hp (hr.le.trans hr') hd hj)
    (h.window hw' hq (hr.le.trans hr') hd hj) hℓ hn hj hj' he hr hr' hB
    (hp.trans ht) (hq.trans ht) hu
  exact ⟨h.late hp hq hpq hs hd' hB' (hatTime_mem hn _) hh,hh⟩

end FPP3
