module

public import FPP3.Braids.TiltSmall
public import FPP3.Braids.SiteSample
public import FPP3.Braids.DecisionRoom
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The site estimate for a mesh admitting the matched profile trials
-/

public section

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
variable {a₀ s₀ t₀ b₀ p₂ q₂ θ₀ U₀ Z₀ F₀ : ℝ} {β₀ α₀ γ₀ : ℝ}


theorem DecisionPlan.cancel (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) (hK : 0 < K) (hn : 1 ≤ n)
    (hB : 0 < B) (hd : 0 < d)
    (hp : s₀ ≤ ‖p₁‖) (hp' : ‖p₁‖ ≤ t₀)
    (hw : Optimum ν ℓ 0 P₃) (hw' : Optimum ν ℓ p₁ P₄)
    (hr : SiteSample ν n ℓ d B e₀ s₀ t₀ α₀ (1/200) K L₀
      (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8) b₀ β₀ F₀)
    (hg : ∀ r : ℚ, (r:ℝ) ∈ Icc ((dyadicSize n)^((1:ℝ)/200)) ((dyadicSize n)^α₀) →
      DecisionRoom ν n ℓ d B L₀ D₄ J ε r)
    (hs : DecisionSupply ν N K C Z L₀ σ D₄ M H D δ η ε p₀ n)
    (hb : SmallBill ν n b₀)
    (hu : ∀ o : MeshSite ν (1/5) n, ∃ U, MeasurableSet U ∧
      (ν : Measure RationalField).real U ≤ (dyadicSize n)^(16:ℝ) ∧
      ∀ X, X ∉ U → MeshWinner ν n ℓ p₁ d B P₃ P₄ o X)
    (ha : DelayStep Pₐ a₀) (hθ : θ ∈ Icc (0:ℝ) 1) :
    siteSum ν (2^n) ℓ p₁ e₀ d B (motionWidth ν (1/5) n) P₃ P₄ ≤
      exp (-(a₀*θ/2*(K/2*((p₀/2)^2)/(N:ℝ)))*(n:ℝ))*meshBill n d B b₀ 0 F₀ +
        ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*(meshBill n d B b₀ β₀ F₀ + meshBill n d B b₀ 1 6) := by
  obtain ⟨S,r₀,hS,hx⟩ := hr
  obtain ⟨hT,hl⟩ := hx p₁ hp hp' P₃ P₄ hw hw'
  have hm := h.mesh hν hℓ hS (fun k hk => hg _ (hS.2.2 k hk).2.2.1)
    hB.le hd.le hw.1 hw'.1 hs hb hl hu
  refine (le_abs_self _).trans ((hm.cancel ha hθ (by positivity) (sq_nonneg _)
    h.2.1 hn).trans ?_)
  exact add_le_add_left (mul_le_mul_of_nonneg_left hT (exp_pos _).le) _

end FPP3
