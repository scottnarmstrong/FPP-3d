module

public import FPP3.Braids.BandChange
public import FPP3.Braids.BandAlarm
public import FPP3.Braids.BandProgram
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common conditional test for every prescribed pair of curves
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


def BandControl (ν : ProbabilityMeasure RationalField) (a b : ℚ) (z : BraidSpace)
    (R J L₀ : ℝ) (t₀ : ℚ) (M Q₀ H D δ η ε p₀ ξ : ℝ) : Prop :=
  ∃ A : Set RationalField, MeasurableSet[bandInfo a b] A ∧
    (ν : Measure RationalField).real A ≤ ξ ∧
    ∃ S₀, D ≤ S₀ ∧ ∀ Φ, TubeGuides Φ a b z R J L₀ →
    ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A →
    ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D) →
      let μ := renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z R)ᶜ) X
      BandSuccess μ p₀ X a b z R t₀ M Q₀ (fun p => Φ p a) (fun p => Φ p b) S₀ H δ η ε ω

theorem BandProgram.control
    (h : BandProgram ν a b z R J L₀ r P₀ Q (M*Q₀) H D δ η ε p₀ N k)
    (hν : MomentLimit ν) (hab : a < b) (ht : 0 < t₀) (hb : b ≤ a+t₀)
    (hR : 0 ≤ R) (hM : 0 ≤ M) (hQ : 0 ≤ Q₀) (hD : D ≤ 4*Q*k)
    (hf : (ν : Measure RationalField).real
      {Y | ¬ FreshBand Y a b (closedBall z (2*R)) t₀ M Q₀} ≤ ξ/20)
    (hp : (ν : Measure RationalField).real
      {Y | ¬ BandPrice Y a b (closedBall z R) r P₀ Q} ≤ ξ/20) :
    BandControl ν a b z R J L₀ t₀ M Q₀ H D δ η ε p₀ ξ := by
  obtain ⟨S,hs,_,hh⟩ := h
  obtain ⟨B,hB,hb',hc⟩ := band_alarm hν hab (ball z R)ᶜ
    ((freshBand_observed a b (closedBall z (2*R)) t₀ M Q₀).union
      (bandPrice_observed a b (closedBall z R) r P₀ Q))
  have hz : ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Z ∂(renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z R)ᶜ) X),
        TypicalField Z := by
    refine Measure.ae_ae_of_ae_comp ?_
    rw [renewal_stationary]
    exact hν.1.regular.and hν.1.unit_budget
  refine ⟨B,hB,hb'.trans ?_,S,hD.trans hs,?_⟩
  · have hh' := (measureReal_union_le _ _).trans (add_le_add hf hp)
    linarith only [hh']
  intro Φ hΦ
  filter_upwards [hh Φ hΦ,hz,hc] with X hx hz' hc'
  intro hX ω hω
  exact (hx ω hω).success ht hb hR hM hQ rfl hz' (hc' hX)

theorem BandControl.relax
    (h : BandControl ν a b z R J L₀ t₀ M Q₀ H D δ η ε p₀ ξ)
    (hd : δ ≤ δ') :
    BandControl ν a b z R J L₀ t₀ M Q₀ H D δ' η ε p₀ ξ := by
  obtain ⟨A,hA,hp,S,hS,hh⟩ := h
  refine ⟨A,hA,hp,S,hS,fun Φ hΦ => ?_⟩
  filter_upwards [hh Φ hΦ] with X hx
  intro hX ω hω
  exact (hx hX ω hω).relax hd le_rfl (by simp)

end FPP3
