module

public import FPP3.Braids.FineAnnuli
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous deterministic selections at coarse and fine scales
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
variable {η : ℝ} {i₀ : RationalStep}
variable {A : ℕ → Prop} {F : ℕ → ℝ} {a₀ b₀ p₀ q₀ : ℝ}

theorem dyadicSize_rpow (n : ℕ) (s : ℝ) :
    (dyadicSize n)^s = ((1:ℝ)/2)^((n:ℝ)*s) := by
  rw [Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 1/2),one_div,inv_pow]
  rfl

theorem dyadicRange_subset (hl : a₀*n ≤ (j:ℝ)) (hu : (j:ℝ)+1 ≤ b₀*n) :
    Ioc (dyadicSize (j+1)) (dyadicSize j) ⊆
      Icc ((dyadicSize n)^b₀) ((dyadicSize n)^a₀) := by
  have he (k : ℕ) : dyadicSize k = ((1:ℝ)/2)^(k:ℝ) := by
    rw [Real.rpow_natCast,one_div,inv_pow]
    rfl
  have h₁ : (dyadicSize n)^b₀ ≤ dyadicSize (j+1) := by
    rw [dyadicSize_rpow,he,Nat.cast_add,Nat.cast_one,mul_comm (n:ℝ)]
    exact Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) hu
  have h₂ : dyadicSize j ≤ (dyadicSize n)^a₀ := by
    rw [dyadicSize_rpow,he,mul_comm (n:ℝ)]
    exact Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) hl
  exact fun _ hx => ⟨h₁.trans hx.1.le,hx.2.trans h₂⟩

def SelectedRecords (ν : ProbabilityMeasure RationalField) (ρ a b : ℝ)
    (n : ℕ) (c : ℝ) : Prop :=
  ∃ (J : Finset ℕ) (S : ℕ → RationalStep), c*n ≤ (J.card:ℝ) ∧
    ∀ j ∈ J, NearRecord ν ρ (S j) ∧
      stepSize (S j) ∈ Ioc (dyadicSize (j+1)) (dyadicSize j) ∧
      stepSize (S j) ∈ Icc ((dyadicSize n)^b) ((dyadicSize n)^a)

theorem ManyAnnuli.select (h : ManyAnnuli (ActiveAnnulus ν ρ) a₀ b₀ n s) :
    SelectedRecords ν ρ a₀ b₀ n s := by
  classical
  obtain ⟨J,hJ,hj⟩ := h
  let S (j : ℕ) := if he : j ∈ J then Classical.choose (hj j he).1 else unitStep
  refine ⟨J,S,hJ,?_⟩
  intro j he
  have hh := Classical.choose_spec (hj j he).1
  simp only [S,dite_eq_left he]
  exact ⟨hh.1,hh.2,dyadicRange_subset (hj j he).2.1 (hj j he).2.2 hh.2⟩

theorem simultaneous_records (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ < 1/3)
    (hb : 0 < b₀) (hη : 0 < η) (hη' : η < 1) :
    ∃ a₁ c d : ℝ, 0 < a₁ ∧ a₁ < b₀ ∧ 0 < c ∧ 0 < d ∧
      ∀ a : ℝ, 0 < a → a ≤ a₁ → ∃ᶠ n in atTop,
        SelectedRecords ν ρ a b₀ n c ∧ SelectedRecords ν ρ (1-η) (1-η/2) n d := by
  obtain ⟨a₁,c,ha,ha',hc,h⟩ := coarse_records hν hρ hr hb
  obtain ⟨d,hd,hh⟩ := fine_records hν hρ hr (a₀ := 1-η) (b₀ := 1-η/2)
    (by linarith) (by linarith) (by linarith)
  refine ⟨a₁,c,d,ha,ha',hc,hd,?_⟩
  intro a ha₀ ha₁
  exact (hh.and_eventually (h a ha₀ ha₁)).mono fun _ hn => ⟨hn.2.select,hn.1.select⟩

end FPP3
