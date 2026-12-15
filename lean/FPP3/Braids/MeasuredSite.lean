module

public import FPP3.Braids.SiteLocalization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability and integrability of the signed mass at one site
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {Ω : Type*} [MeasurableSpace Ω] {G : Ω → RationalField} {F : Ω → ℝ}
    {U : Ω → RationalTrajectory}


theorem assigned_measurable {Z : Ω → BraidSpace} (hz : Measurable Z) (hf : Measurable F)
    (r : ℝ) (k : BraidLabel) :
    Measurable (fun ω => assigned r (Z ω) k (F ω)) :=
  Measurable.ite (measurableSet_eq_fun ((siteLabel_measurable r).comp hz) measurable_const)
    hf measurable_const

theorem centered_measurable (hg : Measurable G) (hu : Measurable U)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ) :
    Measurable (fun ω => centeredIntegral N j ℓ p q e₀ R d₀ B (U ω) (G ω)) ∧
    Measurable (fun ω => centeredMass N j ℓ p q e₀ R d₀ B (U ω) (G ω)) := by
  have hh : Measurable (fun z : Ω × ℝ =>
      centeredDefect N j ℓ p q e₀ R d₀ B (U z.1) (G z.1) z.2) :=
    centeredDefect_measurable (hg.comp measurable_fst) measurable_snd (hu.comp measurable_fst)
      N j ℓ p q e₀ R d₀ B
  exact ⟨(hh.stronglyMeasurable.integral_prod_right' (ν:=volume.restrict (Icc 0 B))).measurable,
    ((continuous_abs.measurable.comp hh).stronglyMeasurable.integral_prod_right' (ν:=volume.restrict (Icc 0 B))).measurable⟩

theorem site_measurable {V : Ω → RationalTrajectory}
    (hg : Measurable G) (hu : Measurable U) (hv : Measurable V) (N j : ℕ)
    (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B r : ℝ) (k : BraidLabel) :
    Measurable (fun ω => siteIntegral N j ℓ p q e₀ R d₀ B r (U ω) (V ω) (G ω) k) ∧
    Measurable (fun ω => siteMass N j ℓ p q e₀ R d₀ B r (U ω) (V ω) (G ω) k) := by
  have hi := centered_measurable hg hu N j ℓ p q e₀ R d₀ B
  have hj := centered_measurable hg hv N j ℓ q p e₀ R d₀ B
  have hx := (measurable_pi_apply (hatTime N (j-1))).comp hu
  have hy := (measurable_pi_apply (hatTime N (j-1))).comp hv
  exact ⟨(assigned_measurable hx hi.1 r k).sub (assigned_measurable hy hj.1 r k),
    (assigned_measurable hx hi.2 r k).add (assigned_measurable hy hj.2 r k)⟩

theorem site_integrable (hw : Measurable P₀) (hw' : Measurable P₁) (hd : 0 ≤ d₀)
    (hB : 0 ≤ B) (ν : ProbabilityMeasure RationalField) (N j : ℕ)
    (ℓ : ℝ) (p q e₀ : BraidSpace) (R r : ℝ) (k : BraidLabel) :
    Integrable (fun X => siteIntegral N j ℓ p q e₀ R d₀ B r (P₀ X) (P₁ X) X k)
      (ν : Measure RationalField) ∧
    Integrable (fun X => siteMass N j ℓ p q e₀ R d₀ B r (P₀ X) (P₁ X) X k)
      (ν : Measure RationalField) := by
  have hh := site_measurable measurable_id hw hw' N j ℓ p q e₀ R d₀ B r k
  have hi : Integrable (fun _ => 6*(N:ℝ)*d₀*B) (ν : Measure RationalField) := integrable_const _
  refine ⟨hi.mono' hh.1.aestronglyMeasurable (ae_of_all _ ?_),
    hi.mono' hh.2.aestronglyMeasurable (ae_of_all _ ?_)⟩
  · intro X
    rw [Real.norm_eq_abs]
    have hm := siteIntegral_bound hd hB N j ℓ p q e₀ R r (P₀ X) (P₁ X) X k
    exact hm.1.trans hm.2
  intro X
  have hm := siteIntegral_bound hd hB N j ℓ p q e₀ R r (P₀ X) (P₁ X) X k
  rw [Real.norm_eq_abs,abs_of_nonneg ((abs_nonneg _).trans hm.1)]
  exact hm.2

end FPP3
