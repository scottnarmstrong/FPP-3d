module

public import FPP3.Prism.MotionBridge
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Rotating an axial plane in three dimensions

The two parameters are the cosine and signed sine. The center lies
on the longitudinal axis.
-/

@[expose] public section

open IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs

namespace FPP3

private theorem eq_of_coordinates {x y : Pt 2} (hl : Pt.lon x = Pt.lon y)
    (ht : ∀ i, Pt.tr x i = Pt.tr y i) : x = y :=
  WithLp.ofLp_injective 2 (Prod.ext hl (PiLp.ext ht))

noncomputable def turnLinear (i : Fin 2) (c s : ℝ) : Pt 2 →ₗ[ℝ] Pt 2 where
  toFun x := Pt.mk (c * Pt.lon x + s * Pt.tr x i)
    (Pt.tr x + EuclideanSpace.single i ((c - 1) * Pt.tr x i - s * Pt.lon x))
  map_add' x y := by
    refine eq_of_coordinates ?_ (fun j => ?_)
    · simp only [Pt.lon_add, Pt.tr_add, Pt.lon_mk, PiLp.add_apply]
      ring
    by_cases h : j = i <;>
      simp [Pt.lon_add, Pt.tr_add, Pt.tr_mk, h]
    ring
  map_smul' a x := by
    refine eq_of_coordinates ?_ (fun j => ?_)
    · simp only [RingHom.id_apply]
      simp only [Pt.lon_smul, Pt.tr_smul, Pt.lon_mk, PiLp.smul_apply, smul_eq_mul]
      ring
    by_cases h : j = i <;>
      simp [Pt.lon_smul, Pt.tr_smul, Pt.tr_mk, h]
    ring

theorem turnLinear_lon (i : Fin 2) (c s : ℝ) (x : Pt 2) :
    Pt.lon (turnLinear i c s x) = c * Pt.lon x + s * Pt.tr x i := rfl

theorem turnLinear_tr (i : Fin 2) (c s : ℝ) (x : Pt 2) :
    Pt.tr (turnLinear i c s x) =
      Pt.tr x + EuclideanSpace.single i ((c - 1) * Pt.tr x i - s * Pt.lon x) := rfl

theorem turnLinear_norm (i : Fin 2) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) (x : Pt 2) :
    ‖turnLinear i c s x‖ = ‖x‖ := by
  refine (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_
  rw [Profiles.norm_sq_eq_lon_tr, Profiles.norm_sq_eq_lon_tr x, turnLinear_lon,
    turnLinear_tr, EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq,
    Fin.sum_univ_two, Fin.sum_univ_two]
  fin_cases i
  · simp
    linear_combination (Pt.lon x ^ 2 + Pt.tr x 0 ^ 2) * h
  simp
  linear_combination (Pt.lon x ^ 2 + Pt.tr x 1 ^ 2) * h

noncomputable def turnIsometry (i : Fin 2) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) :
    Pt 2 ≃ₗᵢ[ℝ] Pt 2 :=
  (show Pt 2 →ₗᵢ[ℝ] Pt 2 from ⟨turnLinear i c s, turnLinear_norm i h⟩).toLinearIsometryEquiv rfl

noncomputable def axialTurn (i : Fin 2) (z : ℝ) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) :
    Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  ((AffineIsometryEquiv.constVAdd ℝ (Pt 2) (-(z • e₁))).trans
    (turnIsometry i h).toAffineIsometryEquiv).trans
      (AffineIsometryEquiv.constVAdd ℝ (Pt 2) (z • e₁))

theorem axialTurn_apply (i : Fin 2) (z : ℝ) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) (x : Pt 2) :
    axialTurn i z h x = z • e₁ + turnLinear i c s (x - z • e₁) := by
  rw [sub_eq_neg_add]
  rfl

theorem axialTurn_center (i : Fin 2) (z : ℝ) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) :
    axialTurn i z h (z • e₁) = z • e₁ := by
  rw [axialTurn_apply, sub_self, map_zero, add_zero]

theorem axialTurn_lon (i : Fin 2) (z : ℝ) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) (x : Pt 2) :
    Pt.lon (axialTurn i z h x) = z + (c * (Pt.lon x - z) + s * Pt.tr x i) := by
  rw [axialTurn_apply, Pt.lon_add, turnLinear_lon, Pt.lon_sub, Pt.tr_sub]
  simp [Pt.lon_smul]

theorem axialTurn_tr (i : Fin 2) (z : ℝ) {c s : ℝ} (h : c ^ 2 + s ^ 2 = 1) (x : Pt 2) :
    Pt.tr (axialTurn i z h x) =
      Pt.tr x + EuclideanSpace.single i ((c - 1) * Pt.tr x i - s * (Pt.lon x - z)) := by
  rw [axialTurn_apply, Pt.tr_add, turnLinear_tr, Pt.lon_sub, Pt.tr_sub]
  simp [Pt.lon_smul]

end FPP3
