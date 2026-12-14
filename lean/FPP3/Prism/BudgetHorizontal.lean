module

public import FPP3.Prism.TripHorizontal
public import FPP3.Prism.RowScales
public import FPP3.Prism.BudgetAlignment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed mean at most one over the scale count

The comparison is simultaneous over all the admissible radii.
The negligible losses come from the mesh, the exceptional
alignment event and the shifted plane interval.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {a b s H I D Q δ W c u n B : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {ψ : ℝ → ℝ}

theorem budget_horizontal (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) :
    ∃ L₀ : ℝ, 2048 ≤ L₀ ∧
      ∀ {M : ℕ} {s H I n B : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
        {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ} {r : ℕ → ℕ},
      CellFamily s H I U → s ≤ 1 → 0 < n → L₀ ≤ log n → 1+log (2+n) ≤ B → B^11000 ≤ n →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) (1/n) (Γ (sel ν))) →
      (∀ k ∈ exposureLevels n, B^1000 ≤ (r k : ℝ) ∧ (r k : ℝ)^2 ≤ n ∧
        1 / log n ^ 6 ≤ √(exposureVariance k*r k)) →
      rowAverage n (fun i k => tripActual μ id U s f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel
        i k (r k) (r k)) ≤ 1 / (scaleCount n : ℝ) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,ε₀,_,hε₀,h₁,hal⟩ := budget_alignment hμ hrad hf hσ ha hb
  refine ⟨max 2048 (max C (max (1/ε₀) (max (4*b+3) (max b ((b+1)/a))))),le_max_left _ _,?_⟩
  intro M s H I n B U Γ sel r hU hs hn hbig hlog hBn hsel hxy hnear hr
  simp only [max_le_iff] at hbig
  obtain ⟨hL,hC,hε,hb₀,hb₁,ha₁⟩ := hbig
  obtain ⟨hn₀,hK,hB,_,hb',hbn,hn₁,hu,hu',hm,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have he : 1/n ≤ ε₀ := by
    rw [div_le_iff₀ hn,mul_comm]
    exact (div_le_iff₀ hε₀).mp (hε.trans (hB.trans hbn))
  obtain ⟨G,hG,hprob,hg⟩ := hal Γ sel (by linarith : 1 ≤ n) (hC.trans hB) hlog
    (one_div_pos.mpr hn).le he hxy hnear
  have hcell := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  obtain ⟨hN,hJ⟩ := record_extent_bound ha hcell hb' (hb₁.trans hB) (ha₁.trans hB)
    hn₁ hm (he.trans h₁)
  have hW : 1 ≤ B^5 := one_le_pow₀ hb'
  have hQ : 0 < B^1100 := pow_pos (zero_lt_one.trans_le hb') _
  have hx (ν) (hν : ν ∈ G) :=
    aligned_mono (hg ν hν) (pow_le_pow_right₀ hb' (by decide : 4 ≤ 5))
  unfold rowAverage
  refine le_trans (Finset.expect_le_expect ?_) (Finset.expect_const
    (exposureLevels_nonempty hK) (1 / (scaleCount n : ℝ))).le
  intro k hk
  obtain ⟨hl,hu₁,hS⟩ := hr k hk
  obtain ⟨hr₁,hr₂⟩ := row_radius_bounds hn₀ (hL.trans hB) hl hu₁
  refine (trip_horizontal_column μ hU hs hf hσ ha hb hc hW hQ hδ hδ' hu hu'
    (one_div_pos.mpr hn).le hn₀ hN hJ hG hsel
    (fun ν hν => ⟨(hxy _).1,(hxy _).2,hnear ν,hx ν hν⟩) hr₁ hr₂ k).trans ?_
  exact horizontal_cost hn₀ hL hB hBn measureReal_nonneg hprob hb₀ (Nat.cast_nonneg _) hu₁ hS

end FPP3
