module

public import FPP3.Braids.TwoStrengths
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting both strengths before choosing a record or any tube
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


def StrengthBudget (ρ u P L : ℝ) (m : ℕ) : Prop :=
  ∃ (H₁ B₁ : Bool → ℝ) (p₀ : ℝ), TwoStrengths P H₁ B₁ ∧ B₁ false ≤ L ∧ 0 < p₀ ∧
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
  ∀ i, NearRecord ν ρ i → ∀ R ≤ (2:ℝ)^m,
    BoxPrices (scaleLaw ν ρ i) R H₁ B₁ p₀ (exp (-u))

theorem uniform_strengths (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hf : PowerBound f) (hf' : ∀ᶠ t : ℝ in atTop, 1 ≤ f t)
    (hg : PowerBound g) (hm : PowerBound (fun t => (M' t:ℝ))) :
    ∃ G : ℝ → ℝ, PowerBound G ∧
      ∀ᶠ t : ℝ in atTop, StrengthBudget ρ (g t) (f t) (G t) (M' t) := by
  obtain ⟨C,K,α,T,h⟩ := box_thresholds hρ hr
  have hc := h.1.le
  have hk := h.2.1.le
  have ha := h.2.2.1.le
  have ht := zero_le_one.trans h.2.2.2.1
  let L := fun t => 100*f t+T
  let S := fun t => safetyPrice ρ C K α (M' t) (g t) (L t)
  let G := fun t => safetyPrice ρ C K α (M' t) (g t) (20*S t)
  have hl : PowerBound L := ((powerBound_const (by norm_num : (0:ℝ) ≤ 100)).mul hf).add
    (powerBound_const ht)
  have hs : PowerBound S := hl.safetyPrice hg hm hρ hc hk ha
  have hG : PowerBound G := ((powerBound_const
    (by norm_num : (0:ℝ) ≤ 20)).mul hs).safetyPrice hg hm hρ hc hk ha
  refine ⟨G,hG,?_⟩
  obtain ⟨_,_,h₀⟩ := hg
  filter_upwards [hf',h₀] with t ht' hu
  let H₁ : Bool → ℝ := fun b => if b then L t else 20*S t
  let B₁ : Bool → ℝ := fun b => if b then S t else G t
  obtain ⟨hh,p,hp,hp'⟩ := h.pair (m:=M' t) (H₁:=H₁) (B₁:=B₁) hu.1 ht'
    (by change T ≤ 100*f t+T; linarith only [ht'])
    (by change 100*f t ≤ 100*f t+T; linarith only [ht]) rfl (fun b => by cases b <;> rfl)
  exact ⟨H₁,B₁,p,hh,le_rfl,hp,hp'⟩

end FPP3
