module

public import FPP3.Braids.ReadyMarks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common exceptional set for all active sites
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}


def ActiveRows (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ θ c L M ℓ δ : ℝ) (p e : BraidSpace) (d B : ℝ)
    (P₁ P₂ : RationalField → RationalTrajectory) (X : RationalField) :=
  TypicalField X ∧ RowLowering ν n S r₀ H₀ ε ζ c L X ∧
  ∀ o : MeshSite ν (1/5) n, 0 < meshMass ν n ℓ p e d B P₁ P₂ o X →
    ActiveMarks ν n S r₀ H₀ ε ζ θ c L M ℓ δ p o X

theorem ActiveMarks.choose (h : ActiveMarks ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ o₀ X)
    (hδ : δ ≤ 1) :
    ∃ j ∈ S, ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ j o₀ X ∧
      X ∈ rowMarks ν ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀) j
        (meshCenter ν (r₀ j) o₀) := by
  obtain ⟨J,hJ,hj,hh⟩ := h
  have he := (mul_nonneg (sub_nonneg.mpr hδ) (Nat.cast_nonneg _)).trans_lt hj
  obtain ⟨j,hj⟩ := Finset.card_pos.mp (by exact_mod_cast he : 0 < J.card)
  exact ⟨j,hJ hj,hh j hj⟩

theorem active_rows_failure (hν : MomentLimit ν) (hL : 0 ≤ L₀)
    (hℓ : 1 ≤ ℓ) (hl : MarkLaw L₀ ε ζ θ K M c)
    (hs : LoweringRows ν S r₀ H₀ ε ζ c K M) (hr : MarkRoom ν ℓ d B D S r₀)
    (ht : (ν : Measure RationalField).real {X | ¬LocalizedSites X n ℓ p₀ e₀
      (motionWidth ν (1/5) n) d B D (P₁ X) (P₂ X)} ≤ T)
    (hm : (ν : Measure RationalField).real
      {X | ¬ (TypicalField X ∧ ManyLocal ν L₀ δ n S (meshRenewal ν n r₀ H₀) X ∧
        RowLowering ν n S r₀ H₀ ε ζ c L₀ X)} ≤ T) :
    (ν : Measure RationalField).real
      {X | ¬ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X} ≤ T+T := by
  refine (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans (add_le_add ht hm))
  intro X hx
  by_cases hh : LocalizedSites X n ℓ p₀ e₀ (motionWidth ν (1/5) n) d B D (P₁ X) (P₂ X)
  · refine Or.inr ?_
    rintro ⟨hu,hv,hf⟩
    exact hx ⟨hu,hf,fun _ hw => active_marks hν hu hL hℓ hl hs hr hh hw hv hf⟩
  exact Or.inl hh

end FPP3
