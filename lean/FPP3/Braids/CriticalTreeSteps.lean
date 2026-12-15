module

public import FPP3.Braids.CriticalTreeRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise step errors on the dyadic box tree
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
variable {g : Pt m ≃ᵃⁱ[ℝ] Pt m} {r₀ : ℝ} {d : Fin m → ℝ}


theorem tree_pair_bound (hm : 1 ≤ m) (hA : 0 < A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hj : 8 ≤ genScale t j) {p q : Pt m}
    (h1 : 15/32 * genScale t j ≤ dist p q) (h2 : dist p q ≤ genScale t j) :
    IsOs X.P 1 (connectionRatio ρ ^ j * (A*t^χ))
      (fun ω => X.passTime ω p q - dist p q) := by
  have ht₀ : 0 < t := by linarith only [ht]
  have hD : dist p q ∈ Icc 1 L :=
    ⟨by linarith only [h1,hj],h2.trans ((genScale_le ht₀.le _).trans ht')⟩
  have hp := zero_lt_one.trans_le hD.1
  refine (profileScale_upper hm hA h p q hD).mono_scale zero_le_one
    (mul_pos hA (by positivity)) ?_
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (connection_power_step hρ hχ ht₀ h2 hp.le) hA.le

theorem critical_tree_steps (hm : 1 ≤ m) (hA : 0 < A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (he : ‖e‖ = 1) (hg : g 0 = x + t • e)
    (hr₀ : 0 ≤ r₀) (hd : ∀ i, 0 ≤ d i)
    (hdiam : ∀ z ∈ g '' stdBox r₀ d, ∀ z' ∈ g '' stdBox r₀ d, dist z z' ≤ t / 8)
    (hline : ∀ z ∈ g '' stdBox r₀ d, ‖perp e (z - x)‖ ≤ w)
    (hj : j ∈ Finset.range (dyadicDepth t))
    (p : Pt m × Pt m) (hp : p ∈ treePairs g r₀ d e t j) :
    IsOs X.P 1 (connectionRatio ρ ^ j * (A*t^χ))
      (fun ω => X.passTime ω p.1 p.2 - dist p.1 p.2) := by
  classical
  obtain ⟨q,_,rfl⟩ := Finset.mem_image.mp hp
  obtain ⟨h1,h2,_⟩ := attached_step (σ := fun i => q.2 i) he hg hdiam hline
    (by linarith only [ht]) hr₀ hd j (fun i => q.1 i) (fun i => (q.2 i).2)
  exact tree_pair_bound hm hA hρ hχ h ht ht'
    (eight_le_genScale (by linarith only [ht]) (Finset.mem_range.mp hj)) h1 h2

end FPP3
