module

public import FPP3.Prism.TripColumnHeat
public import FPP3.Prism.RegretColumnBudget
public import FPP3.Prism.ArrayMismatch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite heat bound on columns between ages one and four
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

theorem sum_arrayRegret_le {r : ℕ} (hr : 1 ≤ r) (hr' : r ≤ 4) :
    (∑ j ∈ Finset.range (J+1), arrayRegret μ f σ a b l n B U Γ sel j r) ≤
      totalRegret μ f σ a b l n B U Γ sel J := by
  refine Finset.sum_le_sum fun j _ => ?_
  have h := arrayRegret_nonneg μ f σ a b l n B U Γ sel j
  unfold rowRegret
  have he : (r:ℝ) = 1 ∨ (r:ℝ) = 2 ∨ (r:ℝ) = 3 ∨ (r:ℝ) = 4 := by
    exact_mod_cast (show r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 by omega)
  rcases he with h₁ | h₂ | h₃ | h₄ <;> simp only [*] <;> linarith only [h 1,h 2,h 3,h 4]

theorem column_heat_budget (hμ : IsWhiteNoise id μ)
    (hpos : ∀ x, 0 ≤ f x)
    (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hD : ∀ z, |deriv σ z| ≤ D ∧ |deriv (deriv σ) z| ≤ D)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hsel : Measurable sel)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1 + log (2 + n) ≤ B) (hBn : B^11000 ≤ n)
    (hbB : b ≤ B) (haB : (b+1)/a ≤ B)
    (hchoice : SlopeChoice (stripEnergy f a b (a/(4*b)) D 1) (pathCurvature f a b D + 4*(stripEnergy f a b (a/(4*b)) D 1)) θ η)
    (hS : rowSize n J ≤ B^1100) (hsize : √(4*stripEnergy f a b (a/(4*b)) D 1) * rowSize n J ≤ B^1100/4)
    (hdepth : J ≤ scaleCount n)
    (hcontact : ∃ (G : Set (WhiteNoiseConfig (Pt 2))) (A : Set (Drawing (BoxGrid M))),
        MeasurableSet G ∧ MeasurableSet A ∧
        (∀ ν ∈ G, let γ := Γ (sel ν)
          γ.toFun 0 = 0 ∧ γ.toFun 1 = n • e₁ ∧
          NearCurve (convolutionDensity f σ ν) (1/n) γ ∧ Aligned γ (B^5) (a/(4*b)) (a/(8*b))) ∧
        (∀ z ∉ A, GoodDraw U (log n) z) ∧
        ∀ k ∈ exposureLevels n, ∀ j : ℕ,
          meanContact μ f b (a/(4*b)) (B^5) (1/n) (tripMesh n) D H (log n) (B^1100) (1/n^100) G A k / rowSize n j ≤ (1/((scaleCount n):ℝ)^2))
    (hfraction : ∀ k ∈ exposureLevels n,
        (∑ i ∈ planeIndices n, meanFractionSq μ U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel k (planeStart n+i)) /
          ((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2))
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n (tripMesh n) Γ sel i) ≤ (planeIndices n).card*(12 + 1600 * log B))
    (hLK : 12 + 1600 * log B ≤ (scaleCount n:ℝ))
    (hregret : totalRegret μ f σ a b l n B U Γ sel J ≤ 1)
    (hs : SquareTilt (remainderBound (stripEnergy f a b (a/(4*b)) D 1)) ξ)
    {r v : ℕ} (hψ : 1 ≤ v) (hψβ : v ≤ r) (hβ' : r ≤ 4) :
    ColumnHeat (μ.prod (normalVector (BoxGrid M))) (boxPoint l) n J (heatBudget (stripEnergy f a b (a/(4*b)) D 1) η θ ξ) (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v r) := by
  obtain ⟨G,A,hG,hA,hg,hz,hcost⟩ := hcontact
  obtain ⟨hn₀,hK,hB,hLB,hb₁,_,hn₈,hu,hu',hum,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  have hQ := pow_pos (zero_lt_one.trans_le hb₁) 1100
  have hW := one_le_pow₀ (n := 5) hb₁
  have he : 1/n ≤ 1 := (one_div_le_one_div_of_le zero_lt_one
    (by linarith : 1 ≤ n)).trans_eq one_div_one
  have hy : ‖n • (e₁ : Pt 2)‖ = n := by
    rw [norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_pos hn,mul_one]
  have hxy' := record_extent_bound ha hb' hb₁ hbB haB hn₈ hum he
  have hxy : (b * ‖n • (e₁ : Pt 2)‖ + 1/n) / a ≤ tripMesh n * recordExtent n ∧
      b * ((b * ‖n • (e₁ : Pt 2)‖ + 1/n) / a) ≤ tripMesh n * recordExtent n := by rw [hy]; exact hxy'
  have hv : (1:ℝ) ≤ v := by exact_mod_cast hψ
  have hv' : (v:ℝ) ≤ r := by exact_mod_cast hψβ
  have hr' : (r:ℝ) ≤ 4 := by exact_mod_cast hβ'
  have hr (k : ℕ) (hk : k ∈ exposureLevels n) (j : ℕ) (hj : j ∈ Finset.range (J+1)) :=
    regret_geometry hn hL hB hBn (hv.trans hv') hr' hS hk hj
  have hS' (j : ℕ) (hj : j ∈ Finset.range (J+1)) :=
    rowSize_mono n (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
  have hcost' := hinfo.trans (mul_le_mul_of_nonneg_left hLK (Nat.cast_nonneg _))
  have hr₀ := (sum_arrayRegret_le (hψ.trans hψβ) hβ').trans hregret
  have hv₀ := (sum_arrayRegret_le hψ (hψβ.trans hβ')).trans hregret
  exact trip_column_heat hμ hU hl hf hpos hσ hD ha hb hc hW (by linarith : 0 ≤ log n)
    hQ hδ hδ' hu hu' hxy.1 hxy.2 hA hz (one_div_pos.mpr hn).le he hg hsel hG
    (fun k hk j hj => (hr k hk j hj).1) hv hv' hr' (regret_plane_mem hn₀)
    (fun i hi k hk j hj => (hr k hk j hj).2.1 i hi)
    (fun k hk => (first_level_depth hn hL hB hBn hk).1)
    (fun j hj => (mul_le_mul_of_nonneg_left (hS' j hj) (sqrt_nonneg _)).trans hsize)
    (fun j hj => (hS' j hj).trans hS) hchoice hn₀ hK hdepth ⟨r,rfl⟩ ⟨v,rfl⟩
    (fun k hk j _ => hcost k hk j) (fun k hk j hj => (hr k hk j hj).2.2.1) hfraction
    hcost' hr₀ hv₀ hs

end FPP3
