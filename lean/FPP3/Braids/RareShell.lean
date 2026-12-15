module

public import FPP3.Braids.FrequentShellTests
public import FPP3.Braids.MeshShellFrequency
public import FPP3.Braids.BandInfo
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Frequency of arbitrarily rare tests made on individual incoming shells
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {G : ℕ → RationalField → Prop} {U' : ℕ → Set RationalField} {F' : ℕ → RationalField → Prop}


def RareShell (ν : ProbabilityMeasure RationalField) (t : ℚ) (ξ : ℝ)
    (S : Finset ℕ) (G : ℕ → RationalField → Prop) : Prop :=
  ∀ k ∈ S, ∃ A : Set RationalField,
    MeasurableSet[bandInfo (shellStart t true k) (shellStop t true k)] A ∧
    (ν : Measure RationalField).real A ≤ ξ ∧
    ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A → G k X

def ManyTests (S : Finset ℕ) (δ : ℝ) (G : ℕ → RationalField → Prop)
    (X : RationalField) : Prop :=
  ∃ J ⊆ S, (1-δ)*(S.card:ℝ) < J.card ∧ ∀ k ∈ J, G k X

theorem RareShell.observe (h : RareShell ν t ξ S G) (hξ : 0 ≤ ξ) :
    ∃ B : ℕ → Set RationalField, (∀ k, MeasurableSet (B k)) ∧
      (∀ k, (ν : Measure RationalField).real (shellObservation t true k ⁻¹' B k) ≤ ξ) ∧
      ∀ᵐ X ∂(ν : Measure RationalField), ∀ k ∈ S, shellObservation t true k X ∉ B k → G k X := by
  have he (k : ℕ) : ∃ A : Set RationalField, MeasurableSet A ∧
      (ν : Measure RationalField).real (shellObservation t true k ⁻¹' A) ≤ ξ ∧
      ∀ᵐ X ∂(ν : Measure RationalField), k ∈ S → shellObservation t true k X ∉ A → G k X := by
    by_cases hk : k ∈ S
    · obtain ⟨_,⟨A,hA,rfl⟩,hp,hh⟩ := h k hk
      exact ⟨A,hA,hp,hh.mono fun _ hx _ => hx⟩
    exact ⟨∅,MeasurableSet.empty,by simpa using hξ,ae_of_all _ fun _ h => False.elim (hk h)⟩
  choose B hB hp hh using he
  exact ⟨B,hB,hp,ae_all_iff.mpr hh⟩

theorem RareShell.frequency (h : RareShell ν t (exp (-α)) S G)
    (hi : RationalIndependent ν) (hα : 0 ≤ α) (hδ : M ≤ (α*δ-4)*K)
    (hK : 0 < K) (hM : 0 ≤ M) (hS : K*(n:ℝ) ≤ S.card) :
    (ν : Measure RationalField).real {X | ¬ ManyTests S δ G X} ≤ exp (-M*(n:ℝ)) := by
  classical
  obtain ⟨B,hB,hp,hh⟩ := h.observe (exp_pos _).le
  let A (j k : ℕ) : Set RationalField := if j = k then B j else ∅
  have hm (j k : ℕ) : MeasurableSet (A j k) := by
    unfold A
    split
    · exact hB _
    exact MeasurableSet.empty
  have he : ShellTail (ν : Measure RationalField) (shellObservation t true) A α := by
    intro j k
    by_cases hj : j = k
    · subst k
      simp only [A,ite_true,shellWeight,shellDistance,Nat.sub_self,
        Nat.cast_zero,mul_zero,zero_add,mul_one,dyadicSize,pow_zero,inv_one]
      exact (mul_le_mul_of_nonneg_right (hp j) (exp_pos α).le).trans_eq
        (by rw [← exp_add,neg_add_cancel,exp_zero])
    simp only [A,ite_eq_right hj,preimage_empty,measureReal_empty,zero_mul]
    exact (dyadicSize_pos _).le
  have ht := he.linear_range hα (shellObservation_measurable t true) hm
    (shellObservation_independent hi t true) hS hK hM hδ
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans ht
  filter_upwards [hh] with X hx
  intro hf
  by_contra hn
  let F := spoiled A (shellObservation t true) S X
  have hF : F ⊆ S := Finset.filter_subset _ _
  have hn' : (F.card:ℝ) < δ*(S.card:ℝ) := lt_of_not_ge hn
  apply hf
  refine ⟨S \ F,Finset.sdiff_subset,?_,?_⟩
  · have hc : ((S \ F).card:ℝ) + F.card = S.card := by
      exact_mod_cast Finset.card_sdiff_add_card_eq_card hF
    linarith
  intro k hk
  obtain ⟨hk',hk''⟩ := Finset.mem_sdiff.mp hk
  exact hx k hk' (fun h => hk'' (Finset.mem_filter.mpr ⟨hk',k,by simpa [A] using h⟩))

end FPP3
