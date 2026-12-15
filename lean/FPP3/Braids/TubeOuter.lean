module

public import FPP3.Braids.TubeDimensions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two outer legs of the endpoint comparison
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
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}
variable {B' : Set (Pt m)} {u v z : Pt m}

theorem tube_outer (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ)) (hw' : 500*w ≤ n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hB : IsRectBox B (g 0)) (hB' : IsRectBox B' (g (r • e₁)))
    (hu : ∀ u ∈ B, dist u (g 0) ≤ w) (hv : ∀ v ∈ B', dist v (g (r • e₁)) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 ((2*connectionBudget m (3/10) b Λ * (boxL m C₀*D)) * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        X.passTime ω (anchorA g n C₀) u + X.passTime ω v (anchorB g n r C₀) + ⟪v-u,frameDir g⟫ ≤
          r + 4*C₀*n + U ω := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hC₀ := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hD₀ := zero_lt_one.trans_le hD
  have ha := zero_lt_one.trans_le hA
  have hρ : (0:ℝ) < 3/10 := by norm_num
  obtain ⟨ht,ht',_⟩ := tube_dimensions hn₀.le hC m
  have h16 : 16 ≤ 2*C₀*n := by linarith only [ht,hn]
  have hw16 : 16*w ≤ 2*C₀*n := by linarith only [hw',ht,hn]
  have hda := one_le_mul_of_one_le_of_one_le hD hA
  have hs := tube_scale_transfer hA hD hχ hχ' hn₀.le hC hΛ hw ht ht'
  obtain ⟨hp,hq,_,hframe⟩ := tube_anchor_frame g n C₀ r
  obtain ⟨U,hU,hU',h₁⟩ := box_connection hm hda hρ hχ h h16 (ht'.trans hL)
    hb hb' hΛ hs.1 (norm_frameDir g) (chordBox_of_radius hB hu hw16 _) hp
  obtain ⟨V,hV,hV',h₂⟩ := box_connection_neg hm hda hρ hχ h h16 (ht'.trans hL)
    hb hb' hΛ hs.1 (norm_frameDir g) (chordBox_of_radius hB' hv hw16 _) hq
  have hc := connectionBudget_pos m hρ hb hΛ
  have hs₀ : 0 < connectionBudget m (3/10) b Λ * (D*A*(2*C₀*n)^χ) :=
    mul_pos hc (mul_pos (zero_lt_one.trans_le hda)
      (rpow_pos_of_pos (hn₀.trans_le ht) χ))
  have hh := isOs_add hU hV hs₀ hs₀
  refine ⟨_,hh.mono_scale zero_le_one (add_pos hs₀ hs₀) ?_,
    (fun ω => add_nonneg (hU' ω) (hV' ω)),?_⟩
  · linarith only [mul_le_mul_of_nonneg_left hs.2 hc.le]
  intro ω u hu' v hv'
  have he : ⟪v-u,frameDir g⟫ + ⟪u-anchorA g n C₀,frameDir g⟫ -
      ⟪v-anchorB g n r C₀,frameDir g⟫ = r + 4*C₀*n := by
    rw [← hframe,← inner_add_left,← inner_sub_left]
    congr 1
    abel
  rw [passTime_comm ω v (anchorB g n r C₀)]
  change _ ≤ _ + (U ω + V ω)
  linarith only [he,h₁ ω u hu',h₂ ω v hv']

end FPP3
