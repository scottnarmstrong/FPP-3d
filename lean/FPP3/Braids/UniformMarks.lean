module

public import FPP3.Braids.ForcedRow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform choices before selecting the radii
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


def MarkLaw (L ε ζ θ K M c : ℝ) :=
  8 ≤ K ∧ K ≤ M ∧ 0 < c ∧
  (∀ H ≥ K, MarkLevel L H ε ζ θ) ∧
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
    ∀ i, NearRecord ν (1/5) i → ∃ H ∈ Icc K M,
      LoweringLevel ν (sub_pos.mpr i.property) H ε ζ c

theorem uniform_marks :
    ∃ ε ζ θ : ℝ, 0 < θ ∧ ∀ L : ℝ, ∀ᶠ K : ℝ in atTop,
      ∃ M c : ℝ, MarkLaw L ε ζ θ K M c := by
  obtain ⟨ε₀,h₀,he⟩ := lowering_levels
  let ε := min ε₀ (1/2)
  have hp : 0 < ε := lt_min h₀ (by norm_num)
  have hl : ε ≤ 1/2 := min_le_right _ _
  let θ := ε/2
  let ζ := θ/2
  have ht := half_pos hp
  have hz : 0 < ζ := half_pos ht
  have hz' : ζ ≤ 1/2 := by unfold ζ θ; linarith only [hl]
  refine ⟨ε,ζ,θ,ht,fun L => ?_⟩
  have hh := eventually_atTop.1 (markLevel_eventually L ht
    (by unfold θ; linarith : 2*θ ≤ ε) (by linarith only [hl]) ⟨hz.le,hz'.trans (by norm_num)⟩ le_rfl)
  obtain ⟨K₀,hK⟩ := hh
  filter_upwards [eventually_ge_atTop (8:ℝ),eventually_ge_atTop K₀,
    he ε hp (min_le_left _ _) ζ hz hz'] with K hK' h₁ h₂
  obtain ⟨M,c,hc,h⟩ := h₂
  refine ⟨max K M,c,hK',le_max_left _ _,hc,fun H hH => hK H (h₁.trans hH),?_⟩
  intro ν hν i hi
  obtain ⟨H,hH,hh⟩ := h ν hν i hi
  exact ⟨H,⟨hH.1,hH.2.trans (le_max_right _ _)⟩,hh⟩

theorem MarkLaw.radius (h : MarkLaw L₀ ε ζ θ K M c) : 0 ≤ markingRadius L₀ M :=
  markingRadius_nonneg _ (by linarith only [h.1,h.2.1])

def RecordedRows (ν : ProbabilityMeasure RationalField) (S : Finset ℕ) (r₀ : ℕ → ℚ) :=
  ∀ j ∈ S, ∃ i, NearRecord ν (1/5) i ∧ r₀ j = i.val.2-i.val.1

theorem MarkLaw.select (h : MarkLaw L₀ ε ζ θ K M c)
    (hν : MomentLimit ν) (hs : SelectedRecords ν (1/5) α β n δ) :
    ∃ (S : Finset ℕ) (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ),
      RecordedRows ν S r₀ ∧ δ*n ≤ (S.card:ℝ) ∧ LoweringRows ν S r₀ H₀ ε ζ c K M ∧
      ∀ j ∈ S, (r₀ j:ℝ) ∈ Icc ((dyadicSize n)^β) ((dyadicSize n)^α) := by
  have hl := h.2.2.2.2 ν hν
  classical
  obtain ⟨S,T,hS,hT⟩ := hs
  let r (j : ℕ) := (T j).val.2-(T j).val.1
  let H (j : ℕ) := if hj : j ∈ S then (hl (T j) (hT j hj).1).choose else K
  have he (j : ℕ) : (r j:ℝ) = stepSize (T j) := stepSize_rat _
  refine ⟨S,r,H,fun j hj => ⟨T j,(hT j hj).1,rfl⟩,hS,?_,fun j hj => he j ▸ (hT j hj).2.2⟩
  intro j hj
  refine ⟨sub_pos.mpr (T j).property,by rw [he]; exact (hT j hj).2.1,?_⟩
  simp only [H,dite_eq_left hj]
  exact (hl (T j) (hT j hj).1).choose_spec

end FPP3
