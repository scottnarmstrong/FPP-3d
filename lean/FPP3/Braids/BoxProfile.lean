module

public import FPP3.Braids.ProjectedBox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exponential envelope for a pair of rectangular boxes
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

theorem subtract_projection_bound {T D P E Z : ℝ} (h : |T-P| ≤ Z)
    (he : 0 ≤ D-P ∧ D-P ≤ E) : |T-D| ≤ Z+E := by
  have hh := abs_le.mp h
  exact abs_le.mpr ⟨by linarith only [hh.1,he.2],by linarith only [hh.2,he.1,he.2]⟩

theorem box_profile (hm : 1 ≤ m) (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*t*(A*t^χ))
    (he : ‖e‖ = 1) (hxy : y-x = s • e) (hts : 16*t ≤ s)
    (hB : ChordBox B x e t w) (hB' : ChordBox B' y e t w)
    (hL : s+2*t ≤ L) :
    ∃ U : X.Ω → ℝ,
      IsOs X.P 1 (4 * (connectionBudget m ρ b Λ * (A*t^χ)) + 2 * (A*(s+2*t)^χ) + (4*w^2/s + 1)/log 2) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |X.passTime ω u v - dist u v| ≤ U ω := by
  obtain ⟨p,q,p',q',V,hl,hr,hV₀,hV',h₁⟩ := projected_box hm hA hρ hχ h ht ht' hb hb' hΛ hw he hxy hts hB hB'
  have hs : 0 < s := by linarith only [ht,hts]
  have ht₀ : 0 < t := by linarith only [ht]
  have hA' := zero_lt_one.trans_le hA
  have h₂ := profileScale_pair_le hm hA' (hρ.le.trans hχ) h
    (p := p) (q := q) ⟨by linarith only [hl,hts,ht],hl.trans_le hL⟩ hl.le
  have h₃ := profileScale_pair_le hm hA' (hρ.le.trans hχ) h
    (p := p') (q := q') ⟨by linarith only [hr,hts,ht],by linarith only [hr,hL,ht]⟩
    (by linarith only [hr,ht] : dist p' q' ≤ s+2*t)
  have hc := connectionBudget_pos m hρ hb hΛ
  have hp := mul_pos hA' (rpow_pos_of_pos (show 0 < s+2*t by positivity) χ)
  have h₄ := isOs_add h₂ h₃ hp hp
  rw [← two_mul] at h₄
  have h₅ := isOs_add hV₀ h₄ (by positivity) (by positivity)
  have hh : 0 ≤ 4*w^2/s := by positivity
  refine ⟨_,isOs_add_const h₅ (by positivity) hh,?_,?_⟩
  · intro ω
    exact add_nonneg (add_nonneg (hV' ω) (add_nonneg (abs_nonneg _) (abs_nonneg _))) hh
  · intro ω u hu v hv
    exact subtract_projection_bound (h₁ ω u hu v hv)
      (projected_excess he hxy hs (by linarith only [hts,ht]) hB hB' hu hv)

end FPP3
