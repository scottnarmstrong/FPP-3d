module

public import FPP3.Prism.RecordFraction
public import FPP3.Prism.LargeWindow
import Mathlib.Tactic.Linarith

/-!
# Small exceptional fraction along an isotropic trip

The same event gives alignment at all crossings, while the
small-denominator estimate is summed over the middle planes.
No conditional independence of the selected record is assumed.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b t W c α ε D p L Q δ u B : ℝ} {N J : ℕ} {y : Pt 2}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}

theorem trip_fraction_sq (hμ : IsWhiteNoise id μ)
    (hpos : ∀ z, 0 ≤ f z) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < ∫ z, f z)
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hd : ∀ z, |deriv σ z| ≤ D)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ B₀ : ℝ, 100 ≤ B₀ ∧ ∀ {n B ε u Q W δ p L s H I : ℝ} {M : ℕ}
      {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} (Γ : ℕ → RectifiableCurve (Pt 2))
      (sel : WhiteNoiseConfig (Pt 2) → ℕ),
      B₀ ≤ B → 1 + log (2 + n) ≤ B → B ^ 800 ≤ n →
      variance (fun ν => passageTime (convolutionDensity f σ ν) 0 (n • e₁)) μ ≤ B ^ 2 →
      0 ≤ ε → ε ≤ 1 / n → 1 / B ^ 100 ≤ u → u ≤ 1 →
      Measurable sel → (∀ j, (Γ j).toFun 0 = 0 ∧ (Γ j).toFun 1 = n • e₁) →
      (∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (sel ν))) →
      B ^ 1100 ≤ Q → B ^ 5 ≤ W → 0 < δ → δ ≤ 1 / B ^ 1100 → ε + (2 * b + 1) * u ≤ 1 →
      CellFamily s H I U → s ≤ 1 → 0 ≤ p → p ≤ 1 → 0 ≤ L →
      6 * (Fintype.card (BoxGrid M) : ℝ) * exp (-(L ^ 2) / 2) ≤ 1 / B ^ 1100 →
      ε + (2 * b + 1) * u + D * (3 * √p * L * (H * ∫ x, f x)) * max W (12 / (a / (4 * b)))
        ≤ Q / 20 →
      (∑ i ∈ planeIndices n, ∫ z,
        cutFraction U (boxPoint s) p f σ Q δ W (a / (4 * b)) u (planeStart n + i)
          (tripCode f σ n u Γ sel i z.1) z ^ 2 ∂μ.prod (normalVector (BoxGrid M))) ≤
        (planeIndices n).card / B ^ 40 := by
  obtain ⟨A,hA,hwindow⟩ := aligned_trip_event hμ hrad hf hσ.continuous ha hb
  obtain ⟨C,_,hden⟩ := trip_denominator_uniform hμ hpos hrad hf hI hσ ha hb hsign
  refine ⟨max A (max C (max 1102 (max b ((b+1)/a)))), hA.trans (le_max_left _ _), ?_⟩
  intro n B ε u Q W δ p L s H I M U Γ sel hB hlog hn hv hε he hu hu' hsel hxy hnear hQ hW hδ hδ' herr
    hU hs hp hp' hL hL' herror
  obtain ⟨hAB,hCB,hlarge,hbB,haB⟩ :=
    (show A ≤ B ∧ C ≤ B ∧ 1102 ≤ B ∧ b ≤ B ∧ (b+1)/a ≤ B by simpa using hB)
  have hB₀ := hA.trans hAB
  have hB₁ : 1 ≤ B := by linarith
  have hBp := zero_lt_one.trans_le hB₁
  have hn₀ := (plane_margin hB₀ hn).1
  have hnp : 0 < n := by linarith
  have hb₀ := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have he' : ε ≤ 1 := he.trans ((div_le_iff₀ hnp).mpr (by linarith))
  have hmn := record_extent_bound ha hb₀ hB₁ hbB haB hn hu he'
  have hy : ‖n • (e₁ : Pt 2)‖ = n := by
    rw [norm_smul, norm_e₁, Real.norm_eq_abs, abs_of_pos hnp, mul_one]
  obtain ⟨G,hG,hG',hg⟩ := hwindow hAB hlog hn hε he hW
  have hδ₁ := hδ'.trans (one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hB₁))
  rw [div_one] at hδ₁
  have hQ₂ := (show 2 ≤ B by linarith).trans ((le_self_pow₀ hB₁ (by decide : 1100 ≠ 0)).trans hQ)
  have hW₄ := (pow_le_pow_right₀ hB₁ (show 4 ≤ 5 by decide)).trans hW
  have hh := hden Γ sel hCB hlog hn hv hε he hu hu' hsel hxy hnear hQ₂ hW₄ hδ.le hδ₁ herr
    (l := fun i => cutLeft (boxPoint s) p (planeStart n + i + 10))
    (r := fun i => cutRight (boxPoint s) p (planeStart n + i + 10))
    (cellFamily_orthogonal hU) (fun _ _ => ⟨cut_unit _ hp hp' _, cut_observed
      (cellFamily_support_one hU hs) le_rfl _⟩)
  refine sum_fraction_budget hB₀ hh ?_
  intro i hi
  have hm := plane_mem hn₀ i hi
  have ht : planeStart n + i ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by
    rw [Pt.lon_smul, Pt.lon_e₁, mul_one]
    constructor <;> linarith only [hm.2.1, hm.2.2, hn₀]
  refine record_fraction_error (Γ := Γ) (α := a / (8 * b)) hμ hU hs hf hpos hσ hd ha hb
    (by positivity) ((one_le_pow₀ hB₁).trans hW) hp hp' hL (lt_of_lt_of_le (by positivity) hu)
    hu' hε hB₀ hQ hδ hδ' hv (by rw [hy]; exact hmn.1) (by rw [hy]; exact hmn.2) ht hG hsel
    ?_ (hG'.trans (alignment_tail_power (by norm_num; exact hlarge))) hL' herror
  intro ν hν
  exact ⟨(hxy _).1,(hxy _).2,hnear ν,hg ν hν _ (hxy _).1 (hxy _).2 (hnear ν)⟩

end FPP3
