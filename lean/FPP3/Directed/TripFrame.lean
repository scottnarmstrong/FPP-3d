module

public import FPP3.Braids.WhiteMotion
public import FPP3.Slow.ContinuumSlow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Coordinates along the line through two endpoints
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

open IsotropicVariance.Paper.Proofs.Bridge

variable {x e : Pt 2} {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {A C δ s n : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}

/-- Coordinates measured from the first endpoint in the direction of the second. -/
structure TripFrame (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (x e : Pt 2) : Prop where
  start : g 0 = x
  finish : ∀ n : ℝ, g (n • e₁) = x + n • e
  axial : ∀ z, ⟪g z - x,e⟫ = Pt.lon z
  width : ∀ z, ‖g z - x - ⟪g z - x,e⟫ • e‖ = ‖Pt.tr z‖

theorem trip_frame (x : Pt 2) (he : ‖e‖ = 1) :
    ∃ g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2, TripFrame g x e := by
  obtain ⟨L,_,hL⟩ := Profiles.exists_rotation (by decide : 1 ≤ 2) he
  let g := L.toAffineIsometryEquiv.trans (AffineIsometryEquiv.constVAdd ℝ (Pt 2) x)
  have hg (z : Pt 2) : g z = x + L z := rfl
  have ha (z : Pt 2) : ⟪g z - x,e⟫ = Pt.lon z := by
    rw [hg,add_sub_cancel_left,← hL,L.inner_map_map,Localization.inner_e₁]
  refine ⟨g,by rw [hg,map_zero,add_zero],fun n => ?_,ha,fun z => ?_⟩
  · rw [hg,map_smul,hL]
  · have hh : Pt.lon z = Pt.lon (Pt.lon z • (e₁ : Pt 2)) := by
      rw [Pt.lon_smul,Pt.lon_e₁,mul_one]
    rw [ha,hg,add_sub_cancel_left,← hL,← map_smul,← map_sub,L.norm_map,
      ← dist_eq_norm,Labels.dist_eq_norm_tr_sub hh,Localization.Pt.tr_smul_e₁,sub_zero]

theorem frame_amplitude (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hn : 0 ≤ n) (x : Pt 2) (he : ‖e‖ = 1) :
    √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) x (x+n • e)) P) =
      axisFluctuation (P.map W) id f σ n := by
  have hd : dist x (x+n • e) = n := by
    rw [dist_comm,dist_eq_norm,add_sub_cancel_left,norm_smul,he,mul_one,Real.norm_of_nonneg hn]
  rw [(identDistrib_passage_axis (by decide : 1 ≤ 2) hW hrad hf hσ ⟨a,b,ha,hb⟩
    x (x+n • e)).variance_eq,hd]
  exact canonical_axisFluctuation hW hrad hf hσ ha hb hn norm_e₁

theorem frame_cost (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (ω : WhiteNoiseConfig (Pt 2)) (p q : Pt 2) :
    passageTime (convolutionDensity f σ (whiteAct g.symm ω)) p q =
      passageTime (convolutionDensity f σ ω) (g p) (g q) := by
  simpa only [AffineIsometryEquiv.symm_apply_apply] using
    white_motion_passage hrad σ g.symm ω (g p) (g q)

end FPP3
