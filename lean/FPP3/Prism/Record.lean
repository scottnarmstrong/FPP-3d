module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import IsotropicVariance.Infra.Entropy.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Entropy cancellation for a crossing record

Write p for conditional probabilities of the record and q for their
restrictions to good outcomes. There can be X likely records and Y records
in total. The desired cancellation is between log X and log α, where α is
an upper bound on the good conditional probabilities. Only the exceptional
mass pays for the full alphabet.
-/

@[expose] public section

open MeasureTheory Filter Real Finset

namespace FPP3

theorem good_mass_log {p q α : ℝ} (hα : 0 < α) (hq : 0 ≤ q)
    (hqp : q ≤ p) (hαq : q ≤ α) (hp : p ≤ 1) :
    p * log p ≤ q * log α + p := by
  rcases (hq.trans hqp).eq_or_lt with h | h
  · have hq₀ := hq.antisymm (hqp.trans_eq h.symm)
    rw [← h, ← hq₀]
    simp
  have hr := log_le_sub_one_of_pos (div_pos h hα)
  rw [log_div h.ne' hα.ne'] at hr
  have hl := mul_le_mul_of_nonneg_left hr hq
  have hu := mul_le_mul_of_nonneg_right hαq (div_nonneg h.le hα.le)
  rw [mul_div_cancel₀ _ hα.ne'] at hu
  linarith [mul_le_mul_of_nonpos_right hqp (log_nonpos h.le hp)]

theorem marginal_code_estimate {p q X : ℝ} (hX : 0 < X)
    (hq : 0 ≤ q) (hqp : q ≤ p) :
    -(q * log p) ≤ q * log X + X⁻¹ := by
  have hl := IsotropicVariance.Infra.Entropy.mul_log_ge q hq (inv_pos.mpr hX)
  rw [log_inv] at hl
  have h : q * log q ≤ q * log p := by
    rcases hq.eq_or_lt with h | h
    · simp [← h]
    · exact mul_le_mul_of_nonneg_left (log_le_log h hqp) hq
  linarith

variable {ι : Type*} [Fintype ι]

theorem finite_information_bound {a g e : ι → ℝ} (S : Finset ι)
    {X Y α : ℝ} (hX : 0 < X) (hY : 0 < Y) (hα : 0 < α)
    (hS : (S.card : ℝ) ≤ X) (hI : (Fintype.card ι : ℝ) ≤ Y)
    (ha : ∑ i, a i = 1) (hg : ∀ i, 0 ≤ g i ∧ g i ≤ a i)
    (hs : ∀ i ∉ S, g i = 0) (he : ∀ i, e i ≤ g i * log α + a i) :
    (∑ i, (e i - a i * log (a i))) ≤ 3 + (∑ i, g i) * log (α * X) +
      (1 - ∑ i, g i) * log Y := by
  classical
  have hsplit (i : ι) :
      e i - a i * log (a i) ≤ a i + g i * log (α * X) + (a i - g i) * log Y +
        (if i ∈ S then X⁻¹ else 0) + Y⁻¹ := by
    have hu : -(g i * log (a i)) ≤ g i * log X + if i ∈ S then X⁻¹ else 0 := by
      by_cases hi : i ∈ S
      · simp only [hi, ↓reduceIte]
        exact marginal_code_estimate hX (hg i).1 (hg i).2
      · simp [hi, hs i hi]
    have hv := marginal_code_estimate (p := a i) (q := a i - g i)
      hY (sub_nonneg.mpr (hg i).2) (sub_le_self _ (hg i).1)
    rw [log_mul hα.ne' hX.ne']
    linarith [he i]
  have h := sum_le_sum (s := Finset.univ) fun i _ => hsplit i
  simp only [sum_add_distrib, ← sum_mul, sum_sub_distrib, sum_ite_mem, univ_inter,
    sum_const, nsmul_eq_mul, card_univ, ha] at h
  have hx : (S.card : ℝ) * X⁻¹ ≤ 1 := by rw [← div_eq_mul_inv, div_le_one hX]; exact hS
  have hy : (Fintype.card ι : ℝ) * Y⁻¹ ≤ 1 := by rw [← div_eq_mul_inv, div_le_one hY]; exact hI
  rw [sum_sub_distrib]
  linarith

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- Mutual information in terms of conditional probabilities p of the
symbols given the observed medium. -/
noncomputable def recordInformation (P : Measure Ω) (p : ι → Ω → ℝ) : ℝ :=
  ∑ i, ((∫ ω, p i ω * log (p i ω) ∂P) - (∫ ω, p i ω ∂P) * log (∫ ω, p i ω ∂P))

theorem integrable_unit_mul_log {p : Ω → ℝ} (hp : AEMeasurable p P)
    (hb : ∀ᵐ ω ∂P, 0 ≤ p ω ∧ p ω ≤ 1) :
    Integrable (fun ω => p ω * log (p ω)) P := by
  refine Integrable.of_bound (continuous_mul_log.measurable.comp_aemeasurable hp).aestronglyMeasurable
    1 ?_
  filter_upwards [hb] with ω hω
  rw [Real.norm_eq_abs]
  exact abs_le.mpr ⟨by linarith [self_sub_one_le_mul_log hω.1, hω.1],
    (mul_nonpos_of_nonneg_of_nonpos hω.1 (log_nonpos hω.1 hω.2)).trans zero_le_one⟩

theorem recordInformation_bound {p q : ι → Ω → ℝ} (S : Finset ι)
    {X Y α : ℝ} (hX : 0 < X) (hY : 0 < Y) (hα : 0 < α)
    (hS : (S.card : ℝ) ≤ X) (hI : (Fintype.card ι : ℝ) ≤ Y)
    (hp : ∀ i, Integrable (p i) P) (hq : ∀ i, Integrable (q i) P)
    (hprob : ∀ᵐ ω ∂P, ∑ i, p i ω = 1)
    (hgood : ∀ i, ∀ᵐ ω ∂P, 0 ≤ q i ω ∧ q i ω ≤ p i ω ∧ q i ω ≤ α ∧ p i ω ≤ 1)
    (hs : ∀ i ∉ S, q i =ᵐ[P] 0) :
    let G := ∑ i, ∫ ω, q i ω ∂P
    recordInformation P p ≤ 3 + G * log (α * X) + (1 - G) * log Y := by
  intro G
  unfold recordInformation
  refine finite_information_bound (g := fun i => ∫ ω, q i ω ∂P) S hX hY hα hS hI ?_ ?_ ?_ ?_
  · rw [← integral_finsetSum _ (fun i _ => hp i), integral_congr_ae hprob]
    simp
  · intro i
    exact ⟨integral_nonneg_of_ae ((hgood i).mono fun _ h => h.1),
      integral_mono_ae (hq i) (hp i) ((hgood i).mono fun _ h => h.2.1)⟩
  · intro i hi
    rw [integral_congr_ae (hs i hi)]
    simp
  · intro i
    have hi := integrable_unit_mul_log (hp i).aemeasurable
      ((hgood i).mono fun _ h => ⟨h.1.trans h.2.1, h.2.2.2⟩)
    rw [← integral_mul_const, ← integral_add ((hq i).mul_const _) (hp i)]
    refine integral_mono_ae hi (((hq i).mul_const _).add (hp i)) ?_
    filter_upwards [hgood i] with ω hω
    exact good_mass_log hα hω.1 hω.2.1 hω.2.2.1 hω.2.2.2

end FPP3
