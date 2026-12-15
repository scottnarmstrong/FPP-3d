module

public import FPP3.Braids.ShiftedProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent choices of the deterministic and exponential scales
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
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}
variable {E Q H D c d ε R : ℝ} {N : ℕ}

theorem sum_shifted_box_cost {α β F T E D W : ℝ} (h : T ≤ F + 4*E + (α+β) + W)
    (hw : W ≤ 4*E) :
    T ≤ F + (max (α-D) 0 + max (β-D) 0) + (8*E + 2*D) := by
  linarith only [h,hw,le_max_left (α-D) 0,le_max_left (β-D) 0]

theorem shifted_box (hm : 1 ≤ m) (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hE : 0 ≤ E) (hw : w^2 ≤ t*E)
    (he : ‖e‖ = 1) (hxy : y-x = s • e) (hts : 16*t ≤ s)
    (hB : ChordBox B x e t w) (hB' : ChordBox B' y e t w)
    (hR : 0 < R)
    (hpair : ∀ p q : Pt m, dist p q ∈ Icc (s/2) (2*s) →
      IsOs X.P 1 R (fun ω => |X.passTime ω p q - dist p q| - D)) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (4 * (connectionBudget m ρ b 0 * (A*t^χ)) + (R+R)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |X.passTime ω u v - dist u v| ≤ U ω + (8*E + 2*D) := by
  obtain ⟨p,q,p',q',U,hl,hr,hU,hU',hh⟩ := shifted_projection hm hA hρ hχ h ht ht' hb hb' hE hw he hxy hts hB hB'
  have ht₀ : 0 < t := by linarith only [ht]
  have hs : 0 < s := by linarith only [ht,hts]
  have hA₀ := zero_lt_one.trans_le hA
  have hc := connectionBudget_pos m hρ hb (le_refl 0)
  have h₁ := isOs_pos (hpair p q (by rw [hl,mem_Icc]; constructor <;> linarith only [hts,ht]))
  have h₂ := isOs_pos (hpair p' q' (by rw [hr,mem_Icc]; constructor <;> linarith only [hts,ht]))
  refine ⟨_,isOs_add hU (isOs_add h₁ h₂ hR hR) (by positivity) (add_pos hR hR),
    fun ω => add_nonneg (hU' ω) (add_nonneg (le_max_right _ _) (le_max_right _ _)),?_⟩
  intro ω u hu v hv
  have hts' : t ≤ s := by linarith only [hts,ht]
  have he' := projected_excess he hxy hs hts' hB hB' hu hv
  have hw' : 4*w^2/s ≤ 4*E := by
    rw [div_le_iff₀ hs]
    linarith only [hw,mul_le_mul_of_nonneg_right hts' hE]
  exact sum_shifted_box_cost (subtract_projection_bound (hh ω u hu v hv) he') hw'

end FPP3
