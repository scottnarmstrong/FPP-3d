module

public import FPP3.Braids.MeshCount
public import FPP3.Braids.MeshTime
public import FPP3.Braids.SpatialRegion
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summable localization error over a time subdivision
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {E E₁ E₂ : Set BraidSpace} {N R : ℕ} {A : ℝ}

theorem exponential_majorant {D : ℝ} (hD : 0 < D) (hs : 0 < s) :
    exp (-(D/s^((3:ℝ)/10))) ≤ ((Nat.factorial 20:ℝ)/D^20)*s^6 := by
  have ht := Real.pow_div_factorial_le_exp (D/s^((3:ℝ)/10)) (by positivity) 20
  have h₀ : (0:ℝ) < (Nat.factorial 20:ℝ) := by exact_mod_cast Nat.factorial_pos 20
  rw [exp_neg]
  refine (inv_anti₀ (by positivity) ht).trans_eq ?_
  rw [div_pow,← rpow_mul_natCast hs.le,
    show (3:ℝ)/10*((20:ℕ):ℝ) = ((6:ℕ):ℝ) by norm_num,rpow_natCast,inv_div,div_div_eq_mul_div,
    div_mul_eq_mul_div]

theorem short_tail (hC : 0 < C) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ s : ℝ, 0 < s →
      2*exp (-((δ/2)^2/(C*s^((3:ℝ)/10)))) ≤ K*s^6 := by
  let D := (δ/2)^2/C
  have hD : 0 < D := by unfold D; positivity
  have h₀ : (0:ℝ) < (Nat.factorial 20:ℝ) := by exact_mod_cast Nat.factorial_pos 20
  refine ⟨2*((Nat.factorial 20:ℝ)/D^20),by positivity,?_⟩
  intro s hs
  rw [← div_div, mul_assoc]
  exact mul_le_mul_of_nonneg_left (exponential_majorant hD hs) (by norm_num)

theorem window_count (R : ℕ) (hN : 1 ≤ N) :
    (Fintype.card (WindowMesh R N) : ℝ) ≤ (4*(R:ℝ)+1)^2 * (N:ℝ)^4 := by
  rw [grid_card]
  push_cast
  have hh : (1:ℝ) ≤ N := by exact_mod_cast hN
  have hh' : (1:ℝ) ≤ (N:ℝ)^2 := one_le_pow₀ hh
  have hs : 2*(2*(R:ℝ)*(N:ℝ)^2)+1 ≤ (4*(R:ℝ)+1)*(N:ℝ)^2 := by linarith only [hh']
  refine (pow_le_pow_left₀ (by positivity) hs 2).trans_eq ?_
  ring

theorem spatial_union_tail (hC : 0 < C) (hδ : 0 < δ) (R : ℕ) (hA : 0 < A) :
    ∃ D : ℝ, 0 < D ∧ ∀ N : ℕ, 1 ≤ N → ∀ s : ℝ, s = A/N →
      (Fintype.card (WindowMesh R N) : ℝ) * (2*exp (-((δ/2)^2/(C*s^((3:ℝ)/10))))) ≤ D/(N:ℝ)^2 := by
  obtain ⟨K,hK,hh⟩ := short_tail hC hδ
  refine ⟨(4*(R:ℝ)+1)^2 * K * A^6,by positivity,?_⟩
  intro N hN s he
  subst s
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  refine (mul_le_mul (window_count R hN) (hh _ (div_pos hA hN')) (by positivity)
    (by positivity)).trans_eq ?_
  field_simp

theorem meshRadius_le_sqrt (hN : 1 ≤ N) (hA : 1/(N:ℝ) ≤ A) : meshRadius N ≤ √(A/N) := by
  have hN' : (1:ℝ) ≤ N := by exact_mod_cast hN
  have hN₀ : (0:ℝ) < N := zero_lt_one.trans_le hN'
  calc
    meshRadius N ≤ (N:ℝ)⁻¹ := by
      rw [meshRadius,sq]
      exact mul_le_of_le_one_left (by positivity) (inv_le_one_of_one_le₀ hN')
    _ ≤ √(A/N) := by
      apply Real.le_sqrt_of_sq_le
      rw [sq,← one_div,div_mul_div_comm,one_mul,← div_div]
      exact div_le_div_of_nonneg_right hA hN₀.le

theorem short_grid (hA : 0 < A) (hδ : 0 < δ) :
    ∀ᶠ N : ℕ in atTop, 1 ≤ N ∧ 0 < A/N ∧ A/N ≤ 1 ∧
      √(A/N) ≤ δ/2 ∧ meshRadius N ≤ √(A/N) := by
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop A
  have he := ht.sqrt
  rw [Real.sqrt_zero] at he
  have hh := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop 1
  filter_upwards [eventually_ge_atTop 1,ht.eventually (ge_mem_nhds zero_lt_one),
    he.eventually (ge_mem_nhds (half_pos hδ)),hh.eventually (ge_mem_nhds hA)] with N hN h₁ h₂ h₃
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  exact ⟨hN,div_pos hA hN',h₁,h₂,meshRadius_le_sqrt hN h₃⟩

theorem regional_step_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hA : 0 < A) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = A/N → ∀ E : Set BraidSpace,
        μ.real {ω | ¬ StepClearance L M j (spatialRegion (recordWidth M j (L j)) δ E) E B H (A/N) t u
      (convolutionDensity f σ ω)} ≤ D/(N:ℝ)^2 := by
  obtain ⟨R,hR⟩ := exists_nat_ge B
  obtain ⟨C,hC,hc⟩ := short_step_bound hμ hrad hf hσ ha hb hX h hH hδ
  obtain ⟨D,hD,hd⟩ := spatial_union_tail hC hδ R hA
  refine ⟨D,hD,?_⟩
  filter_upwards [short_grid hA hδ] with N hN
  obtain ⟨hN,hp,hq,hw,hm⟩ := hN
  filter_upwards [hc _ hp hq hw] with j hj
  intro t u he E
  exact (hj t u he E B N R hN hR hm).trans (hd N hN _ rfl)

end FPP3
