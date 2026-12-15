module

public import FPP3.Braids.TreeBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One point to a whole box for the critical record scales
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}


theorem critical_tree (hm : 1 ≤ m) (hA : 0 < A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hκ : 1 ≤ A*t^χ) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*t*(A*t^χ))
    (he : ‖e‖ = 1) (hB : IsRectBox B (x + t • e))
    (hdiam : ∀ z ∈ B, ∀ z' ∈ B, dist z z' ≤ t / 8)
    (hline : ∀ z ∈ B, infDist z (Set.range fun s : ℝ => x + s • e) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (connectionBudget m ρ b Λ * (A*t^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ z ∈ B, X.passTime ω x z - ⟪z - x, e⟫ ≤ U ω := by
  obtain ⟨g,r₀,d,hr₀,hd,hg,rfl⟩ := hB
  have hp := zero_lt_one.trans_le hκ
  have hline' : ∀ z ∈ g '' stdBox r₀ d, ‖perp e (z-x)‖ ≤ w :=
    fun z hz => (norm_perp_le_infDist he x z).trans (hline z hz)
  have hN : 0 < dyadicDepth t := by
    have hu := (dyadicDepth_spec (t := t) (by linarith only [ht])).2
    by_contra! h0
    rw [Nat.eq_zero_of_le_zero h0] at hu
    norm_num at hu
    linarith only [ht,hu]
  let Y := connectionMax X g r₀ d e t
  have hY : ∀ j ∈ Finset.range (dyadicDepth t),
      IsOs X.P 1 (connectionCharge m ρ (A*t^χ) j) (Y j) :=
    fun _ hj => connectionMax_bound hm hA hρ hχ h ht ht' he hg hr₀ hd hdiam hline' hj
  refine ⟨_,connection_sum_bound hρ hb hΛ hκ hN hY,?_,?_⟩
  · intro ω
    exact add_nonneg (Finset.sum_nonneg fun _ _ => le_max_right _ _) (by positivity)
  · intro ω z hz
    obtain ⟨y,hy,rfl⟩ := hz
    exact dyadicTree_chain X hb' hb he hg hdiam hline' ht hw Y (connectionMax_le X) ω hy

end FPP3
