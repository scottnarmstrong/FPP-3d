module

public import FPP3.Braids.ProfileBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform cost errors for boxes of small relative diameter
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

theorem uniform_boxes (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hb : 0 ≤ b) (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*s*(A*s^χ))
    (hL : 2*s ≤ L) (he : ‖e‖ = 1) (hxy : y-x = s • e)
    (hB : ChordBox B x e (s/16) w) (hB' : ChordBox B' y e (s/16) w) :
    ∃ U : X.Ω → ℝ,
      IsOs X.P 1 (boxBudget m ρ b Λ * (A*s^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |X.passTime ω u v - dist u v| ≤ U ω := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hw' := width_scale_le hA₀.le hχ' hs₀.le hΛ hw
  obtain ⟨U,hU,hU',hh⟩ := box_profile hm hA hρ hχ h
    (by linarith only [hs] : 16 ≤ s/16) (by linarith only [hs,hL]) hb hb'
    (by positivity : 0 ≤ 256*Λ) hw' he hxy (by linarith) hB hB'
    (by linarith only [hs,hL])
  have hc := connectionBudget_pos m hρ hb (by positivity : 0 ≤ 256*Λ)
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  exact ⟨U,hU.mono_scale zero_le_one (by positivity)
    (boxBudget_bound m hA hρ hχ hχ' hs hb hΛ hw),hU',hh⟩

theorem uniform_small_boxes (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hb : 0 ≤ b) (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*s*(A*s^χ))
    (hL : 2*s ≤ L) (hxy : dist x y = s) (hw' : 256*w ≤ s)
    (hB : IsRectBox B x) (hB' : IsRectBox B' y)
    (hu : ∀ u ∈ B, dist u x ≤ w) (hv : ∀ v ∈ B', dist v y ≤ w) :
    ∃ U : X.Ω → ℝ,
      IsOs X.P 1 (boxBudget m ρ b Λ * (A*s^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |X.passTime ω u v - dist u v| ≤ U ω := by
  have hs₀ : 0 < s := by linarith only [hs]
  let e := s⁻¹ • (y-x)
  have he : ‖e‖ = 1 := by
    rw [show e = _ from rfl,norm_smul,norm_inv,Real.norm_eq_abs,abs_of_pos hs₀,
      ← dist_eq_norm,dist_comm,hxy,inv_mul_cancel₀ hs₀.ne']
  have hdir : y-x = s • e := by simp [e,smul_smul,hs₀.ne']
  have ht : 16*w ≤ s/16 := by linarith only [hw']
  exact uniform_boxes hm h hb' hA hρ hχ hχ' hs hb hΛ hw hL he hdir
    (chordBox_of_radius hB hu ht e) (chordBox_of_radius hB' hv ht e)

end FPP3
