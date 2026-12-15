module

public import FPP3.Braids.SlopeCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging a finite set of perturbations with identical laws
-/

@[expose] public section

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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}


theorem slope_probability [IsProbabilityMeasure P] {A : Set Ω₀} (hA : MeasurableSet A)
    {F : Fin N → Ω → Ω₀} (hf : ∀ i, MeasurePreserving (F i) P P₀)
    {S : Ω → Fin N → ℝ → Prop} (hκ : 0 < κ) (hR : 0 ≤ R)
    (h : ∀ ω i, F i ω ∈ A → SlopeSpread (S ω i) κ)
    (hs : ∀ ω i j, i < j → ∀ x y, S ω i x → S ω j y → y ≤ x+κ/2)
    (hb : ∀ ω i x, S ω i x → |x| ≤ R) :
    (N:ℝ)*P₀.real A ≤ 4*R/κ := by
  let G (i : Fin N) := F i ⁻¹' A
  have hg (i : Fin N) : MeasurableSet (G i) := (hf i).measurable hA
  let I (i : Fin N) := (G i).indicator (fun _ => (1:ℝ))
  have hi (i : Fin N) (_ : i ∈ Finset.univ) : Integrable (I i) P :=
    (integrable_const _).indicator (hg i)
  have he (i : Fin N) : ∫ ω, I i ω ∂P = P₀.real A := by
    unfold I
    rw [integral_indicator_const _ (hg i),smul_eq_mul,mul_one]
    exact congrArg ENNReal.toReal ((hf i).measure_preimage hA.nullMeasurableSet)
  have hc : ∀ ω, (∑ i, I i ω) ≤ 4*R/κ := fun ω =>
    slope_indicator (A := G) Finset.univ ω hκ hR (h ω) (hs ω) (hb ω)
  have hp := integral_mono (integrable_finsetSum _ hi) (integrable_const _) hc
  rw [integral_finsetSum _ hi,integral_const,probReal_univ,one_smul] at hp
  simpa only [he,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] using hp

noncomputable def perturbationTime (d₀ : ℝ) (i : Fin N) : ℝ := d₀*i.val/N

theorem perturbationTime_mem (hd : 0 < d₀) (i : Fin N) :
    perturbationTime d₀ i ∈ Icc 0 d₀ := by
  have hN : 0 < N := i.pos
  have hi : (i.val:ℝ) ≤ N := by exact_mod_cast i.isLt.le
  exact ⟨by unfold perturbationTime; positivity,
    (div_le_iff₀ (by positivity)).mpr (mul_le_mul_of_nonneg_left hi hd.le)⟩

theorem perturbationTime_gap (hd : 0 < d₀) {i j : Fin N} (hij : i < j) :
    d₀/N ≤ perturbationTime d₀ j - perturbationTime d₀ i := by
  have hh : (i.val:ℝ)+1 ≤ j.val := by exact_mod_cast (show i.val+1 ≤ j.val from hij)
  rw [perturbationTime,perturbationTime,← sub_div]
  exact div_le_div_of_nonneg_right
    (by linarith only [mul_le_mul_of_nonneg_left hh hd.le]) (Nat.cast_nonneg _)

theorem perturbation_slope_comparison (hN : 0 < N) (hd : 0 < d₀) (hκ : 0 < κ)
    (hτ : 4*τ₀*N ≤ d₀*κ) (h : d₀/N ≤ φ-θ)
    {v₁ v₂ : ℝ} (hv : (φ-θ)*(v₂-v₁) ≤ 2*τ₀) : v₂ ≤ v₁+κ/2 := by
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  have hh : 2*τ₀ ≤ d₀/N*(κ/2) := by
    rw [div_mul_eq_mul_div,le_div_iff₀ hN']
    linarith
  have hf := (show 0 < d₀/N by positivity).trans_le h
  have ht := hv.trans (hh.trans (mul_le_mul_of_nonneg_right h (by positivity)))
  linarith only [le_of_mul_le_mul_left ht hf]

end FPP3
