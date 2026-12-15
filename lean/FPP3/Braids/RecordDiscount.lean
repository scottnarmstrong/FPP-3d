module

public import FPP3.Braids.ExchangeFubini
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniformly cheap prices on durations between one and two
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}

theorem origin_lower_extension (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (ha : 0 < a) (ha' : a ∈ Icc (1:ℚ) 2) (H : ℝ) :
    unitTail ν (H+4) * (1/2) ≤
      (ν : Measure RationalField).real (originAtMost (rationalStep 0 a ha) (-H)) := by
  rcases ha'.1.eq_or_lt with rfl | hh
  · exact (mul_le_of_le_one_right (unitTail_nonneg _ _) (by norm_num)).trans
      (unitTail_antitone ν (show H ≤ H+4 by linarith))
  let j := rationalStep 1 a hh
  have hj : stepSize j ≤ 1 := by
    simp only [j,stepSize,stepEnd,stepStart,rationalStep,Rat.cast_one]
    linarith only [show (a:ℝ) ≤ 2 by exact_mod_cast ha'.2]
  change (ν : Measure RationalField).real (originAtMost unitStep (-(H+4))) * (1/2) ≤ _
  refine (mul_le_mul_of_nonneg_left (extension_price hν hρ hj) measureReal_nonneg).trans ?_
  rw [← originAtMost_product hν.2.2.2.1 (show stepEnd unitStep ≤ stepStart j from le_rfl)]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  rintro ⟨hl,hr⟩
  exact ((hX.1 0 1 a zero_lt_one hh 0 0).1 0).trans
    ((add_le_add hl hr).trans_eq (by ring))

theorem correction_discount (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (hab : a < b) (ht : b-a ∈ Icc (1:ℚ) 2) (x y : BraidSpace) (H : ℝ) :
    unitTail ν (H+4) * (1/2) ≤
      (ν : Measure RationalField).real {X | rationalError X a b x y ≤ -H} := by
  let i := rationalStep 0 (b-a) (sub_pos.mpr hab)
  let j := rationalStep a b hab
  have he : translateStep a i = j := by
    apply Subtype.ext
    exact Prod.ext (zero_add a) (sub_add_cancel b a)
  have hh := origin_lower_extension hν hρ (sub_pos.mpr hab) ht H
  rw [← originAtMost_translate hν.2.1 _ a] at hh
  change unitTail ν (H+4)*(1/2) ≤ (ν : Measure RationalField).real
    (originAtMost (translateStep a i) (-H)) at hh
  rw [he] at hh
  have hl := correctionRV_law hν.2.1 hν.2.2.1 j (x,y)
  have ho : {X | rationalError X a b x y ≤ -H} = correctionRV j (x,y) ⁻¹' Iic (-H) := by
    ext X
    simp only [mem_ofPred_eq,rationalError,rationalCost_apply _ hab]
    rfl
  rw [ho,Measure.real,hl.measure_mem_eq measurableSet_Iic]
  exact hh

theorem record_discount (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (H : ℝ) :
    ∃ p : ℝ, 0 < p ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → ∀ a b : ℚ, a < b → b-a ∈ Icc (1:ℚ) 2 →
        ∀ x y, p ≤ (scaleLaw ν ρ i : Measure RationalField).real
          {X | rationalError X a b x y ≤ -H} := by
  obtain ⟨K,α,_,_,hh⟩ := confined_tail hρ hr
  obtain ⟨u,hu,he⟩ := ((eventually_ge_atTop (H+4)).and hh).exists
  refine ⟨exp (-K*u^α) * (1/2),by positivity,?_⟩
  intro ν hν i hi a b hab ht x y
  have hm := scale_model_step hν hr hi.1
  have hf := (he ν hν i hi).trans ((unitTail_confined hm _ _).trans (unitTail_antitone _ hu))
  exact (mul_le_mul_of_nonneg_right hf (by norm_num : (0:ℝ) ≤ 1/2)).trans
    (correction_discount hm hρ hab ht x y H)

end FPP3
