module

public import FPP3.Braids.SignedIdentity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Resolving ties in a continuum of relative delays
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem generic_lag [SFinite P] (hm : Measurable U) :
    ∀ᵐ c : ℝ, ∀ᵐ x ∂P, c ≠ U x := by
  refine (Measure.ae_ae_comm (p := fun c x => c ≠ U x)
    (measurableSet_eq_fun measurable_fst (hm.comp measurable_snd)).compl).mpr ?_
  exact ae_of_all _ fun x => ae_iff.mpr (by simp)

theorem generic_countable_lag [SFinite P] {ι : Type*} [Countable ι] {F : ι → Ω → ℝ}
    (hm : ∀ i, Measurable (F i)) : ∀ᵐ c : ℝ, ∀ᵐ x ∂P, ∀ i, c ≠ F i x := by
  filter_upwards [ae_all_iff.mpr (fun i => generic_lag (P := P) (hm i))] with c hc
  exact ae_all_iff.mpr hc

noncomputable def strictLag (U V J D₀ : Ω → ℝ) (c : ℝ) (x : Ω) : ℝ :=
  if c = U x - V x then 0 else signedLag U V J D₀ c x

theorem strictLag_joint (hu : Measurable U) (hv : Measurable V) (hj : Measurable J)
    (hd : Measurable D₀) : Measurable (Function.uncurry (strictLag U V J D₀)) := by
  have hm : MeasurableSet {z : ℝ × Ω | z.1 = U z.2 - V z.2} :=
    measurableSet_eq_fun measurable_fst ((hu.comp measurable_snd).sub (hv.comp measurable_snd))
  exact Measurable.ite hm measurable_const (signedLag_joint hu hv hj hd)

theorem strictLag_eq [SFinite P] (hu : Measurable U) (hv : Measurable V) (J D₀ : Ω → ℝ) :
    ∀ᵐ c : ℝ, strictLag U V J D₀ c =ᵐ[P] signedLag U V J D₀ c := by
  filter_upwards [generic_lag (P := P) (hu.sub hv)] with c hc
  exact hc.mono fun _ hx => ite_eq_right hx

omit [MeasurableSpace Ω] in
theorem strictLag_abs (U V J D₀ : Ω → ℝ) (c : ℝ) (x : Ω) :
    |strictLag U V J D₀ c x| ≤ |J x| + |D₀ x| := by
  unfold strictLag
  split
  · rw [abs_zero]
    positivity
  exact signedLag_abs _ _ _ _ _ _

omit [MeasurableSpace Ω] in
theorem strictLag_swap (U V J D₀ : Ω → ℝ) (c : ℝ) (x : Ω) :
    strictLag V U D₀ J (-c) x = -strictLag U V J D₀ c x := by
  unfold strictLag signedLag
  rcases lt_trichotomy c (U x - V x) with h|h|h
  · have hh : V x - U x < -c := by linarith
    simp only [ite_eq_right hh.ne',ite_eq_right hh.not_gt,ite_eq_right h.ne,ite_eq_left h]
  · have hh : -c = V x - U x := by linarith
    rw [ite_eq_left hh,ite_eq_left h,neg_zero]
  have hh : -c < V x - U x := by linarith
  rw [ite_eq_right hh.ne,ite_eq_left hh,ite_eq_right h.ne',ite_eq_right h.not_gt,neg_neg]

end FPP3
