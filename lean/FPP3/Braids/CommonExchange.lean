module

public import FPP3.Braids.UniformOpportunities
public import Mathlib.Combinatorics.Pigeonhole
public import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Using one exchange pattern on every block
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
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}

noncomputable def gainFraction (m : ℕ) : ℝ := 1/(2*(2:ℝ)^m)

theorem gainFraction_pos (m : ℕ) : 0 < gainFraction m := by
  unfold gainFraction
  positivity

theorem gainFraction_anti : Antitone gainFraction := by
  intro i j hij
  exact one_div_le_one_div_of_le (by positivity)
    (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) hij)
      (by norm_num))

theorem common_exchange {A : Fin N → Finset (Fin m) → Prop}
    (h : ManySteps (1/2) (fun j => ∃ S, A j S)) :
    ∃ (S : Finset (Fin m)) (J : Finset (Fin N)),
      gainFraction m * N ≤ (J.card:ℝ) ∧ ∀ j ∈ J, A j S := by
  classical
  obtain ⟨J,hJ,hA⟩ := h.witness
  choose! f hf using hA
  have he : (Finset.univ : Finset (Finset (Fin m))).card •
      (gainFraction m * N) ≤ (J.card:ℝ) := by
    rw [nsmul_eq_mul,Finset.card_univ,Fintype.card_finset,Fintype.card_fin,gainFraction]
    push_cast
    refine le_trans (le_of_eq ?_) hJ
    field_simp
    ring
  obtain ⟨S,_,hh⟩ := Finset.exists_le_card_fiber_of_nsmul_le_card_of_maps_to
    (f := f) (s := J) (t := Finset.univ) (fun _ _ => Finset.mem_univ _)
    Finset.univ_nonempty he
  refine ⟨S,J.filter fun j => f j = S,hh,?_⟩
  intro j hj
  obtain ⟨hj',he'⟩ := Finset.mem_filter.mp hj
  rw [← he']
  exact hf j hj'

def GainAt (τ : ℕ → ℚ) (w : RationalTrajectory) (V : RationalField × RationalField)
    (j : Fin N) (S : Finset (Fin m)) : Prop :=
  ∃ (p : BraidSpace) (B : ℝ),
    (∀ t ∈ Icc (τ j.val) (τ (j.val+1)), ‖w t-p‖ ≤ B) ∧
    ∀ x y : BraidSpace, ‖x‖ ≤ B → ‖y‖ ≤ B →
      ∀ v : ℕ → BraidSpace, (∀ k ≤ m, ‖v k‖ ≤ B) →
      ∃ z : ℕ → BraidSpace,
        blockNodePrice (τ (j.val+1)-τ j.val) S (pairTranslate (τ j.val) p V) x y z + 1 ≤
          blockNodePrice (τ (j.val+1)-τ j.val) S (pairTranslate (τ j.val) p V) x y v

theorem AllOpportunities.pattern (h : AllOpportunities τ N m H B V)
    (hw : ‖w (τ 0)‖ ≤ H) (ha : ActionLe V.1 w (Icc (τ 0) (τ N)) (τ 0) (τ N) N) :
    ∃ (S : Finset (Fin m)) (J : Finset (Fin N)),
      gainFraction m * N ≤ (J.card:ℝ) ∧ ∀ j ∈ J, GainAt τ w V j S := by
  refine common_exchange ((h w hw ha).mono ?_)
  rintro j ⟨p,hp,S,hS⟩
  exact ⟨S,p,B,hp,hS⟩

end FPP3
