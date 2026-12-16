module

public import FPP3.Slow.SlowTubeTree
public import FPP3.Braids.TubeInner
public import FPP3.Braids.TubeOuter
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Box and endpoint estimates for localization
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

noncomputable def slowTubeBoxBudget (χ : ℝ) (m : ℕ) (b D C₀ : ℝ) : ℝ :=
  2 * (connectionBudget m χ b (256*(m:ℝ)) * D) + 2 * (boxL m C₀ * D)

theorem slow_tubeBoxBudget_pos (hχ : 0 < χ) (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D) (hC : 1 ≤ C₀) :
    0 < slowTubeBoxBudget χ m b D C₀ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hd := zero_lt_one.trans_le hD
  have ht := connectionBudget_pos m hχ hb
    (by positivity : 0 ≤ 256*(m:ℝ))
  unfold slowTubeBoxBudget
  positivity

theorem slow_tube_box (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hjk : jk ∈ boxIndex m n W C₀) (A' : ℝ) :
    IsOs X.P 1 (slowTubeBoxBudget χ m b D C₀ * (A*n^χ))
      (Proofs.Localization.boxError X g n r W C₀ 0 10 A' jk) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hc := one_le_boxL (m := m) (zero_le_one.trans hC)
  have hn' := (le_mul_of_one_le_left hn₀.le hc).trans hL
  obtain ⟨hp,hq⟩ := slow_tube_trees hm hA hD hχ hχ' h hn hn' hb hb' hWQ hW hε g C₀ jk
  obtain ⟨hf,hg⟩ := slow_tube_parents hm hA hD hχ hχ' h hn hC hL hW hWn hr hr' g hjk A'
  have ht := connectionBudget_pos m hχ hb
    (by positivity : 0 ≤ 256*(m:ℝ))
  have ha := zero_lt_one.trans_le hA
  have hd := zero_lt_one.trans_le hD
  have hc₀ := zero_lt_one.trans_le hc
  unfold slowTubeBoxBudget
  rw [add_mul,mul_assoc 2,mul_assoc 2]
  exact isOs_boxError X g (by positivity) (by positivity) hp hq hf hg

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}
variable {B' : Set (Pt m)} {u v z : Pt m}

theorem slow_tube_outer (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ)) (hw' : 500*w ≤ n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hB : IsRectBox B (g 0)) (hB' : IsRectBox B' (g (r • e₁)))
    (hu : ∀ u ∈ B, dist u (g 0) ≤ w) (hv : ∀ v ∈ B', dist v (g (r • e₁)) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 ((2*connectionBudget m χ b Λ * (boxL m C₀*D)) * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        X.passTime ω (anchorA g n C₀) u + X.passTime ω v (anchorB g n r C₀) + ⟪v-u,frameDir g⟫ ≤
          r + 4*C₀*n + U ω := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hC₀ := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hD₀ := zero_lt_one.trans_le hD
  have ha := zero_lt_one.trans_le hA
  have hρ := hχ
  obtain ⟨ht,ht',_⟩ := tube_dimensions hn₀.le hC m
  have h16 : 16 ≤ 2*C₀*n := by linarith only [ht,hn]
  have hw16 : 16*w ≤ 2*C₀*n := by linarith only [hw',ht,hn]
  have hda := one_le_mul_of_one_le_of_one_le hD hA
  have hs := slow_tube_scale_transfer hA hD hχ hχ' hn₀.le hC hΛ hw ht ht'
  obtain ⟨hp,hq,_,hframe⟩ := tube_anchor_frame g n C₀ r
  obtain ⟨U,hU,hU',h₁⟩ := box_connection hm hda hρ le_rfl h h16 (ht'.trans hL)
    hb hb' hΛ hs.1 (norm_frameDir g) (chordBox_of_radius hB hu hw16 _) hp
  obtain ⟨V,hV,hV',h₂⟩ := box_connection_neg hm hda hρ le_rfl h h16 (ht'.trans hL)
    hb hb' hΛ hs.1 (norm_frameDir g) (chordBox_of_radius hB' hv hw16 _) hq
  have hc := connectionBudget_pos m hρ hb hΛ
  have hs₀ : 0 < connectionBudget m χ b Λ * (D*A*(2*C₀*n)^χ) :=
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

theorem slow_tube_inner (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 0 < χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ)) (hw' : 500*w ≤ n)
    (hr : n ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hB : IsRectBox B (g 0)) (hB' : IsRectBox B' (g (r • e₁)))
    (hu : ∀ u ∈ B, dist u (g 0) ≤ w) (hv : ∀ v ∈ B', dist v (g (r • e₁)) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 ((boxBudget m χ b Λ * (boxL m C₀*D)) * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        X.passTime ω u v - ⟪v-u,frameDir g⟫ ≤ U ω + 4*Λ*(A*n^χ) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hC₀ := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hD₀ := zero_lt_one.trans_le hD
  have ha := zero_lt_one.trans_le hA
  have hρ := hχ
  have hc := (tube_dimensions hn₀.le hC m).2.2
  have hr₀ := hn₀.trans_le hr
  have hs := slow_tube_scale_transfer hA hD hχ hχ' hn₀.le hC hΛ hw hr
    (by linarith only [hc,hr',hn])
  have hd : dist (g 0) (g (r • e₁)) = r := by
    rw [dist_frame,zero_sub,norm_neg,norm_smul,norm_e₁,mul_one,Real.norm_of_nonneg hr₀.le]
  obtain ⟨U,hU,hU',hh⟩ := uniform_small_boxes hm h hb'
    (one_le_mul_of_one_le_of_one_le hD hA) hρ le_rfl hχ' (hn.trans hr) hb hΛ hs.1
    (by linarith only [hc,hL,hr']) hd (by linarith only [hw',hr,hn])
    hB hB' hu hv
  have hp := boxBudget_pos m hρ hb hΛ
  refine ⟨U,hU.mono_scale zero_le_one (by positivity) ?_,hU',?_⟩
  · linarith only [mul_le_mul_of_nonneg_left hs.2 hp.le]
  intro ω u hu' v hv'
  have he := (profile_excess (norm_frameDir g) hn₀ (tube_anchor_frame g n C₀ r).2.2.1
    hr (by linarith only [hw',hn]) (hu u hu') (hv v hv')).2
  have hw₁ : 4*w^2/n ≤ 4*Λ*(A*n^χ) := by
    rw [div_le_iff₀ hn₀]
    linarith only [hw]
  linarith only [he,hw₁,(abs_le.mp (hh ω u hu' v hv')).2]

end

end FPP3
