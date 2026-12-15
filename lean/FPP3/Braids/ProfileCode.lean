module

public import FPP3.Braids.PriceSlice
public import FPP3.Braids.ArrivalIncrement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Countable exterior data for the exact comparison of profiles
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
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}


abbrev ProfilePair := Bool → ℕ → ℝ

noncomputable def cutProbe (z : BraidSpace) (R : ℝ) (n : ℕ) : BraidSpace :=
  if h : 0 ≤ R then
    let : Nonempty (closedBall z R) := ⟨z,mem_closedBall_self h⟩
    (denseSeq (closedBall z R) n).val
  else z

noncomputable def profileCode (ℓ : ℝ) (p : BraidSpace) (s : ℚ) (z : BraidSpace)
    (R : ℝ) (X : RationalField) : ProfilePair :=
  fun i n => arrivalIncrement X ℓ (familyCenter p i) s z (cutProbe z R n)

theorem profileCode_rest (ℓ : ℝ) (p : BraidSpace) (s t : ℚ) (z : BraidSpace) (R : ℝ) :
    Measurable[restInfo s t] (profileCode ℓ p s z R) := by
  have hl := restInfo_restriction (s:=s) (t:=t) (u:=0) (v:=(s:ℝ))
    (disjoint_left.mpr fun _ h h' => h'.2.not_ge h.1.le)
  have ha (q x : BraidSpace) : Measurable[restInfo s t] (fun X => arrivalPrice X ℓ q s x) :=
    exterior_evaluation (mΩ:=restInfo s t) x (arrivalPrice_measurable ℓ q s) hl
      (fun X => (arrivalPrice_restrict _ _ _ _ _).symm)
  let : MeasurableSpace RationalField := restInfo s t
  exact Measurable.of_eval fun i => Measurable.of_eval fun n =>
    (ha (familyCenter p i) (cutProbe z R n)).sub (ha _ z)

theorem profileCode_shift (hx : RegularField X) (hy : RegularField Y)
    (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R) :
    PairedShift X Y ℓ p₁ s z (closedBall z R) π₀ ↔
      (profileCode ℓ p₁ s z R X) ∘ π₀ = profileCode ℓ p₁ s z R Y := by
  let : Nonempty (closedBall z R) := ⟨z,mem_closedBall_self hR⟩
  have hn (n : ℕ) : cutProbe z R n = (denseSeq (closedBall z R) n).val := by
    simp only [cutProbe,dite_eq_left hR]
  constructor
  · intro h
    funext i n
    exact h i _ (by rw [hn]; exact (denseSeq (closedBall z R) n).property)
  intro h i x hx'
  have he (n : ℕ) := congrFun (congrFun h i) n
  simp only [Function.comp_apply,profileCode,hn] at he
  have hc (Z : RationalField) (hZ : RegularField Z) (j : Bool) :
      Continuous (fun x : closedBall z R => arrivalIncrement Z ℓ (familyCenter p₁ j) s z x) :=
    ((arrivalPrice_continuous hZ.2.1 hℓ _ _).comp continuous_subtype_val).sub continuous_const
  have hh (u : closedBall z R) : arrivalIncrement X ℓ (familyCenter p₁ (π₀ i)) s z u =
      arrivalIncrement Y ℓ (familyCenter p₁ i) s z u :=
    (denseRange_denseSeq (closedBall z R)).induction_on u
      (isClosed_eq (hc X hx (π₀ i)) (hc Y hy i)) he
  exact hh ⟨x,hx'⟩

end FPP3
