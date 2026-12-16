module

public import FPP3.Braids.TubeReach
public import IsotropicVariance.Paper.Proofs.Localization.TiltCore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic region with an additive cost allowance as large as the distance

This is the localization estimate of `tube_reach` with the last unit
of slack in `Localization.region_le` replaced by n.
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
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}
variable {B' : Set (Pt m)} {u v z : Pt m}

theorem tube_reach_linear (hn : 1 ≤ n) (ha : 0 < a) (ha' : ∀ ω y, a ≤ X.ρ ω y)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hw : 500*w ≤ n) (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (ω : X.Ω)
    (hu : dist u (g 0) ≤ w) (hv : dist v (g (r • e₁)) ≤ w)
    (hz : X.passTime ω u z + X.passTime ω z v ≤ X.passTime ω u v + n) :
    ‖g.symm z‖ ≤ tubeReach a b * n := by
  have hh (p q : Pt m) : a*dist p q ≤ X.passTime ω p q ∧ X.passTime ω p q ≤ b*dist p q := by
    unfold Setting.passTime
    rw [← Infra.TimeConstant.passage_eq_surface]
    exact Infra.TimeConstant.passage_bounds ha.le (fun x => ⟨ha' ω x,hb' ω x⟩) p q
  have h₀ : 0 ≤ X.passTime ω z v := (mul_nonneg ha.le dist_nonneg).trans (hh z v).1
  have h₁ := mul_le_mul_of_nonneg_left (dist_le_of_near g hr hu hv) hb
  have h₂ : dist z u ≤ (b*(r+2*w)+n)/a := by
    rw [dist_comm,le_div_iff₀ ha]
    linarith only [hz,h₀,h₁,(hh u v).2,(hh u z).1]
  have h₃ : ‖g.symm z‖ = dist z (g 0) := by
    rw [← dist_zero_right,← g.dist_map (g.symm z) 0,g.apply_symm_apply]
  rw [h₃]
  have hn' := zero_le_one.trans hn
  have he : b*(r+2*w)+n ≤ 4*(b+1)*n := by
    have ht := mul_le_mul_of_nonneg_left (show r+2*w ≤ 3*n by linarith only [hr',hw,hn]) hb
    linarith only [ht,mul_nonneg hb hn',hn]
  refine (dist_triangle z u (g 0)).trans ((add_le_add h₂ hu).trans ?_)
  rw [tubeReach,add_mul,div_mul_eq_mul_div]
  exact add_le_add (div_le_div_of_nonneg_right he ha.le) (by linarith only [hw,hn])

end FPP3
