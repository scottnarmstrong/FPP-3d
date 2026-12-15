module

public import FPP3.Braids.PairSpatial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite choice determined by the remote data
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
variable {Ω ι : Type*} {M₁ M₂ : MeasurableSpace Ω} [m₀ : MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] {A₀ B₀ : ι → Set Ω}

theorem independent_selection (h₁ : M₁ ≤ m₀) (h₂ : M₂ ≤ m₀) (hi : Indep M₁ M₂ P)
    (ha : ∀ i, MeasurableSet[M₁] (A₀ i)) (hb : ∀ i, MeasurableSet[M₂] (B₀ i))
    (hf : ∀ i, P.real (B₀ i) ≤ ε) (J : Finset ι) :
    P.real (⋃ i ∈ J, A₀ i) * (1-ε) ≤ P.real (⋃ i ∈ J, A₀ i ∩ (B₀ i)ᶜ) := by
  classical
  induction J using Finset.induction_on with
  | empty => simp
  | @insert i J _ ih =>
    let A := ⋃ j ∈ J, A₀ j
    let G := ⋃ j ∈ J, A₀ j ∩ (B₀ j)ᶜ
    let D := A₀ i \ A
    have hm : MeasurableSet[M₁] A :=
      MeasurableSet.biUnion J.finite_toSet.countable fun j _ => ha j
    have hd : MeasurableSet[M₁] D := (ha i).diff hm
    have hh : P.real (D ∩ (B₀ i)ᶜ) = P.real D * (1-P.real (B₀ i)) := by
      have he := (Indep_iff _ _ _).mp hi D (B₀ i)ᶜ hd (hb i).compl
      have h' : P.real (D ∩ (B₀ i)ᶜ) = P.real D * P.real (B₀ i)ᶜ := by
        rw [Measure.real,he,ENNReal.toReal_mul]
        rfl
      rw [h',measureReal_compl (h₂ _ (hb i)),probReal_univ]
    have hsub : G ⊆ A := by
      intro ω hω
      obtain ⟨j,hj,h⟩ := mem_iUnion₂.mp hω
      exact mem_iUnion₂.mpr ⟨j,hj,h.1⟩
    have hs : P.real (D ∩ (B₀ i)ᶜ) ≥ P.real D * (1-ε) :=
      hh.symm ▸ mul_le_mul_of_nonneg_left (sub_le_sub_left (hf i) 1) measureReal_nonneg
    have hu (C : ι → Set Ω) : (⋃ j ∈ insert i J, C j) = C i ∪ ⋃ j ∈ J, C j := by
      change (⋃ j ∈ ((insert i J : Finset ι) : Set ι), C j) = _
      rw [Finset.coe_insert,Set.biUnion_insert]
      rfl
    have he : (⋃ j ∈ insert i J, A₀ j) = A ∪ D := by
      rw [hu]
      change A₀ i ∪ A = A ∪ (A₀ i \ A)
      ext x
      simp only [mem_union,Set.mem_sdiff]
      tauto
    rw [he,measureReal_union (show Disjoint A D from disjoint_sdiff_right) (h₁ _ hd)
      (measure_ne_top P _) (measure_ne_top P _),
      add_mul,hu]
    refine (add_le_add ih hs).trans ?_
    have hj : Disjoint G (D ∩ (B₀ i)ᶜ) :=
      disjoint_sdiff_right.mono hsub inter_subset_left
    rw [← measureReal_union hj ((h₁ _ hd).inter (h₂ _ (hb i)).compl)
      (measure_ne_top P _) (measure_ne_top P _)]
    exact measureReal_mono (union_subset subset_union_right
      (fun _ h => Or.inl ⟨h.1.1,h.2⟩))

end FPP3
