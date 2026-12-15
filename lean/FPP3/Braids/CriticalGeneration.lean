module

public import FPP3.Braids.CriticalTreeSteps
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The maximum over a generation of the dyadic tree
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {g : Pt m ≃ᵃⁱ[ℝ] Pt m} {r₀ : ℝ} {d : Fin m → ℝ}


noncomputable def connectionMax (X : Setting m) (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (r₀ : ℝ) (d : Fin m → ℝ) (e : Pt m) (t : ℝ) (j : ℕ) : X.Ω → ℝ :=
  (treePairs g r₀ d e t j).sup' (treePairs_nonempty g r₀ d e t j)
    (fun p ω => X.passTime ω p.1 p.2 - dist p.1 p.2)

noncomputable def connectionCharge (m : ℕ) (ρ κ : ℝ) (j : ℕ) : ℝ :=
  4 * (m + 1) * ((j:ℝ) + 1) * (connectionRatio ρ ^ j * κ)

theorem connectionCharge_pos (m : ℕ) (ρ : ℝ) (hκ : 0 < κ) (j : ℕ) :
    0 < connectionCharge m ρ κ j := by
  have hr := connectionRatio_pos ρ
  unfold connectionCharge
  positivity

theorem connectionMax_le (X : Setting m) (j : ℕ) (ω : X.Ω)
    (p : Pt m × Pt m) (hp : p ∈ treePairs g r₀ d e t j) :
    X.passTime ω p.1 p.2 - dist p.1 p.2 ≤ connectionMax X g r₀ d e t j ω :=
  Finset.le_sup' (fun p ω => X.passTime ω p.1 p.2 - dist p.1 p.2) hp ω

theorem connectionMax_bound (hm : 1 ≤ m) (hA : 0 < A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (he : ‖e‖ = 1) (hg : g 0 = x + t • e)
    (hr₀ : 0 ≤ r₀) (hd : ∀ i, 0 ≤ d i)
    (hdiam : ∀ z ∈ g '' stdBox r₀ d, ∀ z' ∈ g '' stdBox r₀ d, dist z z' ≤ t / 8)
    (hline : ∀ z ∈ g '' stdBox r₀ d, ‖perp e (z - x)‖ ≤ w)
    (hj : j ∈ Finset.range (dyadicDepth t)) :
    IsOs X.P 1 (connectionCharge m ρ (A*t^χ) j) (connectionMax X g r₀ d e t j) := by
  have ht₀ : 0 < t := by linarith only [ht]
  have hc : 0 < connectionRatio ρ ^ j / treeRatio ^ j :=
    div_pos (pow_pos (connectionRatio_pos ρ) _) (pow_pos treeRatio_pos _)
  have heq : connectionRatio ρ ^ j / treeRatio ^ j * treeRatio ^ j = connectionRatio ρ ^ j :=
    div_mul_cancel₀ _ (pow_pos treeRatio_pos _).ne'
  unfold connectionMax connectionCharge
  rw [← heq]
  refine isOs_generation (mul_pos hA (by positivity)) hc (fun p hp => ?_)
  rw [heq]
  exact critical_tree_steps hm hA hρ hχ h ht ht' he hg hr₀ hd hdiam hline hj p hp

end FPP3
