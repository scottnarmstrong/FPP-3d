module

public import FPP3.Braids.GateDelay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Almost every delay has disjoint feasible entrances and distinct finite minima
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {Ω : Type*} [MeasurableSpace Ω] {G : Ω → RationalField} {F V : Ω → ℝ}
variable {J : Ω → RationalTrajectory → Prop} {L : Set RationalTrajectory}


theorem familyGate_nonempty_measurable (hg : Measurable G) (hf : Measurable F) (ℓ : ℝ)
    (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) :
    MeasurableSet {ω | (familyGate (G ω) ℓ p q a (F ω) R d₀).Nonempty} :=
  entranceGate_nonempty (g:=fun ω => entranceDelay (G ω) ℓ p q a)
    (fun x => (entranceDelay_coordinate ℓ p q a x).comp hg) hf R d₀

theorem familyMinimum_measurable (hg : Measurable G) (hf : Measurable F) (ℓ : ℝ)
    (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) :
    Measurable (fun ω => familyMinimum (G ω) ℓ p q a (F ω) R d₀) :=
  gateMinimum_measurable hg hf ℓ p q a R d₀

theorem gateTie_measurable (hg : Measurable G) (hf : Measurable F) (ℓ : ℝ)
    (p q : BraidSpace) (a : ℚ) (R d₀ : ℝ) :
    MeasurableSet {ω | GateTie (G ω) ℓ p q a (F ω) R d₀} :=
  (familyGate_nonempty_measurable hg hf ℓ p q a R d₀).inter
    ((familyGate_nonempty_measurable hg hf.neg ℓ q p a R d₀).inter
      (measurableSet_eq_fun (familyMinimum_measurable hg hf ℓ p q a R d₀)
        ((familyMinimum_measurable hg hf.neg ℓ q p a R d₀).add hf)))

theorem generic_gates (hν : InterpolatedLimit ν) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p q : BraidSpace) (R d₀ : ℝ) :
    ∀ᵐ c₀ : ℝ, ∀ᵐ X ∂(ν : Measure RationalField), ¬GateTie X ℓ p q a c₀ R d₀ ∧
      ∀ x ∈ familyGate X ℓ p q a c₀ R d₀, ∀ y ∈ familyGate X ℓ q p a (-c₀) R d₀,
        d₀ ≤ dist x y := by
  have hn : ∀ᵐ c₀ : ℝ, ∀ᵐ X ∂(ν : Measure RationalField), ¬GateTie X ℓ p q a c₀ R d₀ := by
    refine (Measure.ae_ae_comm (p:=fun c₀ X => ¬GateTie X ℓ p q a c₀ R d₀)
      (gateTie_measurable measurable_snd measurable_fst ℓ p q a R d₀).compl).mpr ?_
    filter_upwards [hν.regular] with X hX
    exact gateTie_null hX.1 hX.2.1 hℓ ht p q R d₀
  filter_upwards [hn,familyGate_separated ν ℓ p q a] with c₀ hh hs
  filter_upwards [hh,hs] with X h₁ h₂
  exact ⟨h₁,h₂ R d₀⟩

end FPP3
