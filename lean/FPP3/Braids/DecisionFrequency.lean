module

public import FPP3.Braids.RenewalAvailable
public import FPP3.Braids.ShellExamples
public import FPP3.Braids.DecisionEvents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Frequency of the original shell tests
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}


open scoped Classical

theorem ShellRegular.increase (h : ShellRegular ν ρ C Z t z k X) (hρ : 0 < ρ)
    (hC : 0 ≤ C) (hZ : Z ≤ u) : ShellRegular ν ρ C u t z k X := by
  intro σ j hf
  exact hf (ShellControl.increase (not_not.mp (h σ j)) hρ hC
    (mul_le_mul_of_nonneg_right hZ (zero_le_one.trans (shellInflation_one _))))

def DecisionFrequency (ν : ProbabilityMeasure RationalField) (C Z K : ℝ) (n : ℕ) :=
  ∀ S : Finset ℕ, K*(n:ℝ) ≤ S.card →
    (ν : Measure RationalField).real {X | ¬ ∀ o : MeshSite ν (1/5) n,
      ManyTests S (1/100) (fun k Y => Y ∈ decisionInput ν C Z
        (meshSiteTime o) (meshSitePoint o) k) X} ≤ (dyadicSize n)^(16:ℝ)

theorem ShellLaw.decision (h : ShellLaw ν (1/5) C) (hν : MomentLimit ν) (hC : 0 ≤ C)
    (hK : 0 < K) : ∀ᶠ Z : ℝ in atTop, ∀ᶠ n : ℕ in atTop, DecisionFrequency ν C Z K n := by
  have hm := mul_nonneg (by norm_num : (0:ℝ) ≤ 16+7)
    (log_nonneg (by norm_num : (1:ℝ) ≤ 2))
  obtain ⟨Z₀,_,hh⟩ := h.regular hν.1.1.2.2.2.2.2.1 (by norm_num : (0:ℝ) < 1/100) hK hm
  filter_upwards [eventually_ge_atTop Z₀] with Z hZ
  filter_upwards [mesh_site_union hν (by norm_num : (0:ℝ)<1/5) (by norm_num) 16] with n hn
  intro S hs
  let F (o : MeshSite ν (1/5) n) (X : RationalField) := S.filter fun k =>
    ¬ShellRegular ν (1/5) C Z₀ (meshSiteTime o) (meshSitePoint o) k X
  let A (o : MeshSite ν (1/5) n) := {X | (1:ℝ)/100*S.card ≤ (F o X).card}
  have ha := hn A (fun o => hh _ _ S n hs)
  refine (measureReal_mono ?_).trans ha
  intro X hx
  by_contra hb
  apply hx
  intro o
  have hf : ((F o X).card:ℝ) < 1/100*S.card :=
    lt_of_not_ge fun hg => hb (mem_iUnion.mpr ⟨o,hg⟩)
  refine ⟨S \ F o X,Finset.sdiff_subset,?_,?_⟩
  · have hF : F o X ⊆ S := Finset.filter_subset _ _
    have hc : ((S \ F o X).card:ℝ) + (F o X).card = S.card := by
      exact_mod_cast Finset.card_sdiff_add_card_eq_card hF
    linarith
  intro k hk
  obtain ⟨hk',hk''⟩ := Finset.mem_sdiff.mp hk
  exact ShellRegular.increase (not_not.mp fun h => hk'' (Finset.mem_filter.mpr ⟨hk',h⟩))
    (by norm_num) hC hZ

end FPP3
