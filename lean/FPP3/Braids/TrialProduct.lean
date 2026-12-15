module

public import FPP3.Braids.DelayedTrials
public import FPP3.Braids.DelayTilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability and dependence on the earlier rows
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}
variable {P₀ : ℕ → Ω → ℝ}


noncomputable def trialProduct {Ω : Type*} (d : ℕ) (a : ℝ)
    (P : ℕ → Ω → ℝ) (n : ℕ) (x : Ω) :=
  delayProduct d a (fun j => P j x) n

noncomputable def trialTilt {Ω : Type*} (θ : ℝ) (P Q : ℕ → Ω → ℝ) (k : ℕ) (x : Ω) :=
  P k x - θ*Q k x

omit [MeasurableSpace Ω] in
theorem trialProduct_zero (d : ℕ) (a : ℝ) (P : ℕ → Ω → ℝ) (x : Ω) :
    trialProduct d a P 0 x = 1 := delayProduct_zero _ _ _

omit [MeasurableSpace Ω] in
theorem trialProduct_succ (d : ℕ) (a : ℝ) (P : ℕ → Ω → ℝ) (k : ℕ) (x : Ω) :
    trialProduct d a P (k+1) x =
      trialProduct d a P k x - a*trialProduct d a P (k-d) x * P k x := delayProduct_succ _ _ _ _

omit [MeasurableSpace Ω] in
theorem trialProduct_eq (d : ℕ) (a : ℝ) (P : ℕ → Ω → ℝ)
    (h : ∀ j < n, P j x = P j y) :
    trialProduct d a P n x = trialProduct d a P n y := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [trialProduct_zero,trialProduct_zero]
    | succ n =>
      rw [trialProduct_succ,trialProduct_succ,ih n (by omega) (fun j hj => h j (by omega)),
        ih (n-d) (by omega) (fun j hj => h j (by omega)),h n (Nat.lt_succ_self _)]

omit [MeasurableSpace Ω] in
theorem PastWeights.products (h : PastWeights P₁ Q₁ n x y) (d : ℕ) (a θ : ℝ) :
    trialProduct d a P₁ n x = trialProduct d a P₁ n y ∧
    trialProduct d a (trialTilt θ P₁ Q₁) n x = trialProduct d a (trialTilt θ P₁ Q₁) n y := by
  refine ⟨trialProduct_eq d a P₁ (fun j hj => (h j hj).1),trialProduct_eq d a _ ?_⟩
  intro j hj
  rw [trialTilt,trialTilt,(h j hj).1,(h j hj).2]

theorem trialProduct_measurable (d : ℕ) (a : ℝ) (hp : ∀ j, Measurable (P₁ j)) (n : ℕ) :
    Measurable (trialProduct d a P₁ n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero =>
      have he : trialProduct d a P₁ 0 = fun _ => 1 := funext (trialProduct_zero _ _ _)
      rw [he]
      exact measurable_const
    | succ n =>
      have he : trialProduct d a P₁ (n+1) = fun x =>
          trialProduct d a P₁ n x - a*trialProduct d a P₁ (n-d) x * P₁ n x :=
        funext (trialProduct_succ _ _ _ _)
      rw [he]
      exact (ih n (by omega)).sub ((measurable_const.mul (ih (n-d) (by omega))).mul (hp n))

theorem trialTilt_measurable (hp : ∀ j, Measurable (P₁ j)) (hq : ∀ j, Measurable (Q₁ j))
    (θ : ℝ) (n : ℕ) : Measurable (trialTilt θ P₁ Q₁ n) :=
  (hp n).sub (measurable_const.mul (hq n))

end FPP3
