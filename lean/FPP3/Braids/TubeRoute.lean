module

public import FPP3.Braids.TubeOuter
public import FPP3.Braids.TubeInner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform upper comparison through both endpoint boxes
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

noncomputable def tubeRouteBudget (m : ℕ) (b D C₀ Λ : ℝ) : ℝ :=
  2*connectionBudget m (3/10) b Λ * (boxL m C₀*D) + boxBudget m (3/10) b Λ * (boxL m C₀*D)

theorem tubeRouteBudget_pos (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D)
    (hC : 1 ≤ C₀) (hΛ : 0 ≤ Λ) : 0 < tubeRouteBudget m b D C₀ Λ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hd := zero_lt_one.trans_le hD
  have hρ : (0:ℝ) < 3/10 := by norm_num
  have he := connectionBudget_pos m hρ hb hΛ
  have hf := boxBudget_pos m hρ hb hΛ
  unfold tubeRouteBudget
  positivity

theorem tube_route (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*n*(A*n^χ)) (hw' : 500*w ≤ n)
    (hr : n ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hB : IsRectBox B (g 0)) (hB' : IsRectBox B' (g (r • e₁)))
    (hu : ∀ u ∈ B, dist u (g 0) ≤ w) (hv : ∀ v ∈ B', dist v (g (r • e₁)) ≤ w) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (tubeRouteBudget m b D C₀ Λ * (A*n^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        X.passTime ω (anchorA g n C₀) u + X.passTime ω v (anchorB g n r C₀) + X.passTime ω u v ≤
          r + 4*C₀*n + U ω + 4*Λ*(A*n^χ) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hC₀ := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hD₀ := zero_lt_one.trans_le hD
  have ha := zero_lt_one.trans_le hA
  have hρ : (0:ℝ) < 3/10 := by norm_num
  have he := connectionBudget_pos m hρ hb hΛ
  have hf := boxBudget_pos m hρ hb hΛ
  obtain ⟨U,hU,hU',hh⟩ := tube_outer (r := r) hm hA hD hχ hχ' h hn hC hL hb hb' hΛ hw hw' g hB hB' hu hv
  obtain ⟨V,hV,hV',hk⟩ := tube_inner hm hA hD hχ hχ' h hn hC hL hb hb' hΛ hw hw' hr hr' g hB hB' hu hv
  have hs := isOs_add hU hV (by positivity) (by positivity)
  rw [← add_mul] at hs
  refine ⟨_,hs,(fun ω => add_nonneg (hU' ω) (hV' ω)),?_⟩
  intro ω u hu' v hv'
  linarith only [hh ω u hu' v hv',hk ω u hu' v hv']

end FPP3
