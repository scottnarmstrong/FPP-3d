module

public import FPP3.Braids.ShortFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Combining finite lists of outer-measure estimates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

theorem failure_pair [IsFiniteMeasure P] {A B : Ω → Prop} {α β : ℝ}
    (hA : P.real {ω | ¬ A ω} ≤ α) (hB : P.real {ω | ¬ B ω} ≤ β) :
    P.real {ω | ¬ (A ω ∧ B ω)} ≤ α+β := by
  apply le_trans _ ((measureReal_union_le {ω | ¬ A ω} {ω | ¬ B ω}).trans (add_le_add hA hB))
  refine measureReal_mono ?_
  intro ω hω
  by_cases hh : A ω
  · exact Or.inr fun hk => hω ⟨hh,hk⟩
  exact Or.inl hh

theorem failure_seven [IsFiniteMeasure P] {A B C D E F G R : Ω → Prop}
    (hA : P.real {ω | ¬ A ω} ≤ δ/7) (hB : P.real {ω | ¬ B ω} ≤ δ/7)
    (hC : P.real {ω | ¬ C ω} ≤ δ/7) (hD : P.real {ω | ¬ D ω} ≤ δ/7)
    (hE : P.real {ω | ¬ E ω} ≤ δ/7) (hF : P.real {ω | ¬ F ω} ≤ δ/7)
    (hG : P.real {ω | ¬ G ω} ≤ δ/7)
    (h : ∀ ω, A ω → B ω → C ω → D ω → E ω → F ω → G ω → R ω) :
    P.real {ω | ¬ R ω} ≤ δ := by
  have hh := failure_pair (failure_pair (failure_pair hA hB) hC)
    (failure_pair (failure_pair hD hE) (failure_pair hF hG))
  refine (measureReal_mono ?_).trans (hh.trans_eq (by ring))
  rintro ω hω ⟨⟨⟨ha,hb⟩,hc⟩,⟨⟨hd,he⟩,hf,hg⟩⟩
  exact hω (h ω ha hb hc hd he hf hg)

end FPP3
