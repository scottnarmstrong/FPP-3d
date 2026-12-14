module

public import FPP3.Prism.CoordinateLaw
import Mathlib.Tactic.Ring

/-!
# Mixing two independent Gaussian vectors

Coordinate-dependent rotations include revealing any subset of the
coordinates completely. The complementary vector is again independent
standard Gaussian.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory

namespace FPP3

variable {ι : Type*}

/-- Return the observed and the unobserved standard Gaussian vectors. -/
noncomputable def normalPair (a b : ι → ℝ) (z : (ι → ℝ) × (ι → ℝ)) :
    (ι → ℝ) × (ι → ℝ) :=
  (a * z.1 + b * z.2, b * z.1 - a * z.2)

theorem normalPair_involution {a b : ι → ℝ} (h : ∀ i, a i ^ 2 + b i ^ 2 = 1) :
    Function.Involutive (normalPair a b) := by
  intro z
  apply Prod.ext <;> funext i
  · simp only [normalPair, Pi.add_apply, Pi.mul_apply, Pi.sub_apply]
    calc
      _ = (a i ^ 2 + b i ^ 2) * z.1 i := by ring
      _ = _ := by rw [h, one_mul]
  · simp only [normalPair, Pi.add_apply, Pi.mul_apply, Pi.sub_apply]
    calc
      _ = (a i ^ 2 + b i ^ 2) * z.2 i := by ring
      _ = _ := by rw [h, one_mul]

variable [Fintype ι]

omit [Fintype ι] in
theorem measurable_normalPair (a b : ι → ℝ) : Measurable (normalPair a b) := by
  unfold normalPair
  fun_prop

private theorem normal_char (L : StrongDual ℝ ℝ) :
    charFunDual (gaussianReal 0 1) L = Complex.exp (-(↑(L 1 ^ 2) : ℂ) / 2) := by
  rw [charFunDual_eq_charFun_map_one, gaussianReal_map_continuousLinearMap, charFun_gaussianReal]
  simp [Real.coe_toNNReal _ (sq_nonneg _), neg_div]

private theorem pair_char [DecidableEq ι] (L : StrongDual ℝ ((ι → ℝ) × (ι → ℝ))) :
    charFunDual ((normalVector ι).prod (normalVector ι)) L =
      ∏ i, Complex.exp (-(↑(L (Pi.single i 1, 0) ^ 2 + L (0, Pi.single i 1) ^ 2) : ℂ) / 2) := by
  rw [charFunDual_prod, normalVector, charFunDual_pi, charFunDual_pi, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [normal_char, normal_char, ← Complex.exp_add]
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.inl_apply,
    ContinuousLinearMap.inr_apply, ContinuousLinearMap.single_apply, Complex.ofReal_add]
  congr 1
  ring

omit [Fintype ι] in
private theorem pair_energy [DecidableEq ι] {a b : ι → ℝ} (h : ∀ i, a i ^ 2 + b i ^ 2 = 1)
    (L : StrongDual ℝ ((ι → ℝ) × (ι → ℝ))) (i : ι) :
    L (normalPair a b (Pi.single i 1, 0)) ^ 2 +
      L (normalPair a b (0, Pi.single i 1)) ^ 2 =
        L (Pi.single i 1, 0) ^ 2 + L (0, Pi.single i 1) ^ 2 := by
  let x : (ι → ℝ) × (ι → ℝ) := (Pi.single i 1, 0)
  let y : (ι → ℝ) × (ι → ℝ) := (0, Pi.single i 1)
  have he : normalPair a b x = a i • x + b i • y := by
    ext j <;> by_cases hj : j = i <;> simp [normalPair, x, y, hj]
  have hf : normalPair a b y = b i • x - a i • y := by
    ext j <;> by_cases hj : j = i <;> simp [normalPair, x, y, hj]
  rw [he, hf, map_add, map_sub, map_smul, map_smul, map_smul, map_smul]
  simp only [smul_eq_mul]
  calc
    _ = (a i ^ 2 + b i ^ 2) * (L x ^ 2 + L y ^ 2) := by ring
    _ = _ := by rw [h, one_mul]

theorem normalPair_preserving {a b : ι → ℝ} (h : ∀ i, a i ^ 2 + b i ^ 2 = 1) :
    MeasurePreserving (normalPair a b)
      ((normalVector ι).prod (normalVector ι)) ((normalVector ι).prod (normalVector ι)) := by
  classical
  refine ⟨measurable_normalPair _ _, ?_⟩
  let F : ((ι → ℝ) × (ι → ℝ)) →L[ℝ] (ι → ℝ) × (ι → ℝ) :=
    { toFun := normalPair a b
      map_add' := by
        intro x y
        ext i <;> simp [normalPair] <;> ring
      map_smul' := by
        intro t x
        ext i <;> simp [normalPair]
        ring
      cont := by unfold normalPair; fun_prop }
  change Measure.map F _ = _
  apply Measure.ext_of_charFunDual
  funext L
  rw [charFunDual_map, pair_char, pair_char]
  refine Finset.prod_congr rfl fun i _ => ?_
  exact congrArg (fun r : ℝ => Complex.exp (-(r : ℂ) / 2)) (pair_energy h L i)

end FPP3
