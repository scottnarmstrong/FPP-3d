module

public import FPP3.Braids.DecisionFrequency
public import FPP3.Braids.DecisionBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous shell tests for the original and renewed fields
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


def DecisionMesh (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ) (r₀ : ℕ → ℚ)
    (N : ℕ) (C Z L σ D₄ M H D δ η ε p₀ : ℝ) (X : RationalField) : Prop :=
  EligibleMesh ν n S r₀ N L σ D₄ M H D δ η ε p₀ X ∧
  (∀ o : MeshSite ν (1/5) n, ManyTests S (1/100) (fun k Y => Y ∈ decisionInput ν C Z
    (meshSiteTime o) (meshSitePoint o) k) X) ∧
  ∀ o : MeshSite ν (1/5) n, ManyTests S (1/100)
    (RenewalAvailable ν C Z D₄ p₀ N (meshSiteTime o) (meshSitePoint o) r₀) X

theorem decision_mesh_exception {A₀ A₁ A₂ : RationalField → Prop}
    (h₀ : (ν : Measure RationalField).real {X | ¬ A₀ X} ≤ u)
    (h₁ : (ν : Measure RationalField).real {X | ¬ A₁ X} ≤ u)
    (h₂ : (ν : Measure RationalField).real {X | ¬ A₂ X} ≤ u) :
    ∃ U : Set RationalField, MeasurableSet U ∧ (ν : Measure RationalField).real U ≤ 3*u ∧
      ∀ X, X ∉ U → A₀ X ∧ A₁ X ∧ A₂ X := by
  let A := {X | ¬ A₀ X} ∪ ({X | ¬ A₁ X} ∪ {X | ¬ A₂ X})
  refine ⟨toMeasurable (ν : Measure RationalField) A,measurableSet_toMeasurable _ _,?_,?_⟩
  · have hh : (ν : Measure RationalField).real A ≤ 3*u :=
      (measureReal_union_le _ _).trans ((add_le_add h₀
        ((measureReal_union_le _ _).trans (add_le_add h₁ h₂))).trans_eq (by ring))
    simpa only [Measure.real,measure_toMeasurable] using hh
  intro X hx
  have ha : X ∉ A := fun h => hx (subset_toMeasurable _ _ h)
  exact ⟨not_not.mp fun h => ha (.inl h),not_not.mp fun h => ha (.inr (.inl h)),
    not_not.mp fun h => ha (.inr (.inr h))⟩

def DecisionSupply (ν : ProbabilityMeasure RationalField) (N : ℕ)
    (K C Z L σ D₄ M H D δ η ε p₀ : ℝ) (n : ℕ) :=
  ∀ {α β : ℝ} {S : Finset ℕ} {r₀ : ℕ → ℚ}, CoarseRows ν n α β K S r₀ →
    ∃ U : Set RationalField, MeasurableSet U ∧
      (ν : Measure RationalField).real U ≤ 3*(dyadicSize n)^16 ∧
      ∀ X, X ∉ U → DecisionMesh ν n S r₀ N C Z L σ D₄ M H D δ η ε p₀ X

theorem UniformEligibility.supply (h : UniformEligibility L₀ σ N D₄ M H D δ η ε p₀ ξ)
    (hν : MomentLimit ν) (hp : 0 < p₀) (hK : 0 < K) (hξ : 0 < ξ)
    (hs : ∀ᶠ n : ℕ in atTop, RareMesh ν n K 16 (1/100) ξ) :
    ∃ C Z L₁, DecisionBudget ν C Z L₁ ∧
    ∀ᶠ n : ℕ in atTop, DecisionSupply ν N K C Z L₀ σ D₄ M H D δ η ε p₀ n := by
  obtain ⟨C,hC,hc⟩ := shell_law hν (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  obtain ⟨Z,hZ,hz,he⟩ := ((eventually_ge_atTop (1:ℝ)).and
    ((hc.decision hν hC.le hK).and (renewal_threshold N p₀ hξ))).exists
  obtain ⟨L₁,hl⟩ := decision_budget hν hC.le hZ
  refine ⟨C,Z,L₁,hl,?_⟩
  filter_upwards [hs,hz] with n hn hb
  intro α β S r₀ hr
  have h₀ := h.frequent hν hr hn
  have h₁ := hb S hr.1
  have h₂ := hn S hr.1 (fun o => RenewalAvailable ν C Z D₄ p₀ N
    (meshSiteTime o) (meshSitePoint o) r₀)
    (fun o => hc.available hν hp (zero_le_one.trans hZ) he r₀ S _ _ D₄)
  have hh := decision_mesh_exception h₀ h₁ h₂
  rw [Real.rpow_ofNat] at hh
  exact hh

end FPP3
