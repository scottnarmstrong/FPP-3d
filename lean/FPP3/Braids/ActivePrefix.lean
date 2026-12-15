module

public import FPP3.Braids.SiteContribution
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Witnesses for a positive local mass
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


def RivalPrefixes (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ)
    (z : BraidSpace) (D τ₀ : ℝ) : Prop :=
  ∃ w w' : RationalTrajectory, FreeNear X ℓ p τ₀ w ∧ FreeNear X ℓ q τ₀ w' ∧
    dist (w a) z ≤ D ∧ dist (w' a) z ≤ D ∧
    Disjoint (trackGraph 0 a w) (trackGraph 0 a w')

theorem RivalPrefixes.swap (h : RivalPrefixes X ℓ p q a z D τ₀) :
    RivalPrefixes X ℓ q p a z D τ₀ := by
  obtain ⟨w,w',hp,hq,hx,hy,hd⟩ := h
  exact ⟨w',w,hq,hp,hy,hx,hd.symm⟩

theorem WinnerWindow.active (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hr : 0 < r) (hd : r ≤ d₀) (hB : 0 ≤ B) (hp : ‖p‖ ≤ R) {k : BraidLabel}
    (hu : 0 < assigned r (w (hatTime N (j-1))) k (centeredMass N j ℓ p q e₀ R d₀ B w X)) :
    RivalPrefixes X ℓ p q (hatTime N (j-1)) (labelPosition r k) (2*d₀) (4*B) := by
  unfold assigned at hu
  split at hu
  · rename_i hk
    have hh : ∃ v, centeredDefect N j ℓ p q e₀ R d₀ B w X v ≠ 0 := by
      by_contra! hz
      simp [centeredMass,hz] at hu
    obtain ⟨v,hv⟩ := hh
    rw [hw.centered_eq hℓ hN hj hj' he (hr.le.trans hd) q v] at hv
    obtain ⟨_,_,_,u,hy,hu',hg⟩ := hw.defect_rival hℓ hN hB hp hv
    have hx := siteLabel_dist hr (w (hatTime N (j-1)))
    rw [hk] at hx
    have hz := dist_triangle (u (hatTime N (j-1))) (w (hatTime N (j-1))) (labelPosition r k)
    rw [dist_comm (u _) (w _)] at hz
    exact ⟨w,u,hw.2.2.1.1.increase (by positivity),hu'.increase (by linarith only [hB]),
      by linarith only [hx,hr,hd],by linarith only [hx,hy,hz,hr,hd],hg⟩
  exact (lt_irrefl _ hu).elim

end FPP3
