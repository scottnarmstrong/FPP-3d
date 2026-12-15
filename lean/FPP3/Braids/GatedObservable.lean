module

public import FPP3.Braids.GatedWinner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability in the lag and an integrable bound uniform in that lag
-/

@[expose] public section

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


theorem gatedWinner_measurable (hg : Measurable G) (hf : Measurable F) (N j : ℕ)
    (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ) :
    Measurable (fun ω => gatedWinner N j ℓ p q e₀ (F ω) R d₀ B (G ω)) := by
  let a := hatTime N (j-1)
  have ha := familyGate_nonempty_measurable hg hf ℓ p q a R d₀
  have hb := familyGate_nonempty_measurable hg hf.neg ℓ q p a R d₀
  have hu := familyMinimum_measurable hg hf ℓ p q a R d₀
  have hv := (familyMinimum_measurable hg hf.neg ℓ q p a R d₀).add hf
  have hc := (comparisonCap_measurable hg hf ℓ p q a (hatTime N (j+1)) R).add
    (show Measurable (fun _ : Ω => B) from measurable_const)
  have hd := familySlope_measurable hg hf 1 N j ℓ p q e₀ a R d₀
  have he := familySlope_measurable hg hf.neg 1 N j ℓ q p e₀ a R d₀
  exact ((leadWeight_measurable hb ha hv hu hc).mul he).sub
    ((leadWeight_measurable ha hb hu hv hc).mul hd)

theorem gatedPair_abs (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (c₀ R d₀ B : ℝ)
    (Z₀ : RationalField × RationalField) :
    |gatedPair N j ℓ p q e₀ c₀ R d₀ B Z₀| ≤
      |familySlope 1 N j ℓ q p e₀ (hatTime N (j-1)) (-c₀) R d₀ Z₀.2| +
      |familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ Z₀.1| :=
  signedWinner_abs _ _ _ _ _ _ _ _

noncomputable def gatedBudget (N : ℕ) (ℓ : ℝ) (p q : BraidSpace) (R K : ℝ) : ℝ :=
  (ℓ + (4*(N:ℝ))*gateRadius ℓ q R K) + (ℓ + (4*(N:ℝ))*gateRadius ℓ p R K)

theorem gatedWinner_abs (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (j : ℕ) (p q : BraidSpace) (c₀ d₀ B : ℝ) :
    |gatedWinner N j ℓ p q e₀ c₀ R d₀ B X| ≤ gatedBudget N ℓ p q R K :=
  (gatedPair_abs N j ℓ p q e₀ c₀ R d₀ B (X,X)).trans (add_le_add
    (familySlope_abs hX h hK hℓ (hatTime_mem hN _) hR he hN j q p (-c₀) d₀ (abs_one (α:=ℝ)))
    (familySlope_abs hX h hK hℓ (hatTime_mem hN _) hR he hN j p q c₀ d₀ (abs_one (α:=ℝ))))

theorem InterpolatedLimit.gatedBudget_memLp (hν : InterpolatedLimit ν) (hℓ : 0 ≤ ℓ)
    (hR : 0 ≤ R) (p q : BraidSpace) (N : ℕ) :
    MemLp (fun X => gatedBudget N ℓ p q R (unitBudget X)) 2 (ν : Measure RationalField) :=
  ((memLp_const ℓ).add ((hν.gateRadius_memLp hℓ hR q).const_mul (4*(N:ℝ)))).add
    ((memLp_const ℓ).add ((hν.gateRadius_memLp hℓ hR p).const_mul (4*(N:ℝ))))

end FPP3
