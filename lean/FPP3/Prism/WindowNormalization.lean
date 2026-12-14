module

public import FPP3.Prism.DisplacementProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Energy and semiconcavity after dividing by the block scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}

theorem stripEnergy_scale (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D R : ℝ) :
    stripEnergy f a b c D R = stripEnergy f a b c D 1 * R := by
  unfold stripEnergy
  ring

theorem blockRadius_add (n : ℝ) (m l j k : ℕ) :
    blockRadius n (m+l) j k = blockRadius n m j k * exposureVariance l := by
  rw [blockRadius,blockRadius,exposureVariance,pow_add]
  field_simp

theorem block_scaled_energy (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D n : ℝ) (hs : 0 < s)
    (m j k : ℕ) (y : ℝ) :
    (1/√(blockRadius n m j k*s))^2 *
      (stripEnergy f a b c D (blockRadius n m j k*y)*s) =
        stripEnergy f a b c D 1*y := by
  have hu := blockRadius_pos n m j k
  rw [stripEnergy_scale f a b c D (_*y),div_pow,sq_sqrt (by positivity)]
  field_simp

theorem window_scaled_global (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D n : ℝ) (hs : 0 < s)
    (m j k : ℕ) :
    (1/√(blockRadius n m j k*s))^2 * (stripEnergy f a b c D (4 * rowRadius n j k) * s) =
      (4*(stripEnergy f a b c D 1)*(2:ℝ)^m) := by
  have he : 4 * (rowRadius n j k : ℝ) = blockRadius n m j k * (4*(2:ℝ)^m) := by
    unfold blockRadius
    field_simp
  rw [he,block_scaled_energy f a b c D n hs]
  ring

theorem scaled_curvature {E K R : ℝ} (he : 0 ≤ E) (hk : 0 ≤ K) (hr : 1 ≤ R)
    (hs : 0 < s) (hs' : s ≤ 1) (hQ : √(R*s) ≤ Q) :
    (1/√(R*s))*((K + E*(4*R)/Q)*s) ≤ K+4*E := by
  have hr' := zero_lt_one.trans_le hr
  have hz : 0 < √(R*s) := by positivity
  have hq := hz.trans_le hQ
  have hl : s ≤ √(R*s) := by
    rw [le_sqrt hs.le (by positivity),sq]
    exact mul_le_mul_of_nonneg_right (hs'.trans hr) hs.le
  have hu : √(R*s)/Q ≤ 1 := (div_le_one hq).mpr hQ
  calc
    _ = K*(s/√(R*s)) + 4*E*(√(R*s)/Q) := by
      field_simp
      rw [sq_sqrt (by positivity)]
      ring
    _ ≤ _ := add_le_add (mul_le_of_le_one_right hk ((div_le_one hz).mpr hl))
      (mul_le_of_le_one_right (by positivity) hu)

end FPP3
