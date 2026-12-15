module

public import FPP3.Braids.BandEndpoints
public import FPP3.Braids.LocalThreshold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximation under the realized conditional probability measure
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


theorem endPrices_tail [IsFiniteMeasure μ] (hab : a < b)
    (hx : ∀ p, Tendsto (fun n => X₀ n p) atTop (𝓝 (x₁ p)))
    (hy : ∀ p, Tendsto (fun n => Y₀ n p) atTop (𝓝 (y₁ p))) (hε : 0 < ε) :
    Tendsto (fun n => μ.real {Z | ¬ EndPrices a b (X₀ n) (Y₀ n) x₁ y₁ ε Z})
      atTop (𝓝 0) := by
  let S := fun n => {Z | ¬ EndPrices a b (X₀ n) (Y₀ n) x₁ y₁ ε Z}
  have hm (n : ℕ) : MeasurableSet (S n) := by
    refine MeasurableSet.compl ?_
    have he : IsClosed {Z | EndPrices a b (X₀ n) (Y₀ n) x₁ y₁ ε Z} :=
      closed_all fun p => isClosed_le (rationalCost_continuous hab (x₁ p) (y₁ p))
        ((rationalCost_continuous hab (X₀ n p) (Y₀ n p)).add continuous_const)
    exact he.measurableSet
  have hh (Z : RationalField) : ∀ᶠ n in atTop, Z ∉ S n := by
    have hu : ∀ᶠ n in atTop, EndPrices a b (X₀ n) (Y₀ n) x₁ y₁ ε Z := by
      refine eventually_all.mpr fun p => ?_
      let F := Z (rationalStep a b hab)
      have ht := (F.continuous.tendsto (x₁ p,y₁ p)).comp ((hx p).prodMk_nhds (hy p))
      have he := ht.eventually (lt_mem_nhds
        (show F (x₁ p,y₁ p) - ε < F (x₁ p,y₁ p) by linarith))
      filter_upwards [he] with n hn
      change F (x₁ p,y₁ p) - ε < F (X₀ n p,Y₀ n p) at hn
      rw [rationalCost_apply _ hab,rationalCost_apply _ hab]
      exact (sub_le_iff_le_add.mp hn.le)
    exact hu.mono fun _ hn hh => hh hn
  have he : ∀ᵐ Z ∂μ, Tendsto (fun n => eventTest (S n) Z) atTop (𝓝 0) := by
    refine ae_of_all _ fun Z => tendsto_const_nhds.congr' ?_
    exact (hh Z).mono fun _ hn => (eventTest_notMem hn).symm
  have ht := tendsto_integral_of_dominated_convergence (μ := μ) (F := fun n => eventTest (S n))
    (f := fun _ => (0:ℝ)) (fun _ => (1:ℝ))
    (fun n => (eventTest_measurable (hm n)).aestronglyMeasurable) (integrable_const _)
    (fun n => Eventually.of_forall (eventTest_unit (S n)).norm) he
  simp only [eventTest_integral μ (hm _),integral_zero] at ht
  exact ht

theorem bandSuccess_limit [IsFiniteMeasure μ] (hab : a < b)
    (hx : ∀ p, Tendsto (fun n => X₀ n p) atTop (𝓝 (x₁ p)))
    (hy : ∀ p, Tendsto (fun n => Y₀ n p) atTop (𝓝 (y₁ p)))
    (hη : η < η') (hε : ε < ε') (hp : 0 < p₀)
    (h : ∀ n, BandSuccess μ p₀ X a b z R t₀ M Q₀ (X₀ n) (Y₀ n) S₀ H δ η ε ω) :
    BandSuccess μ (p₀/2) X a b z R t₀ M Q₀ x₁ y₁ S₀ H δ η' ε' ω := by
  have hx' : ∀ᶠ n in atTop, ∀ p, dist (X₀ n p) (x₁ p) + η ≤ η' := by
    refine eventually_all.mpr fun p => ?_
    exact ((hx p).eventually (ball_mem_nhds _ (sub_pos.mpr hη))).mono
      fun _ hn => le_sub_iff_add_le.mp (mem_ball.mp hn).le
  have hy' : ∀ᶠ n in atTop, ∀ p, dist (Y₀ n p) (y₁ p) + η ≤ η' := by
    refine eventually_all.mpr fun p => ?_
    exact ((hy p).eventually (ball_mem_nhds _ (sub_pos.mpr hη))).mono
      fun _ hn => le_sub_iff_add_le.mp (mem_ball.mp hn).le
  have hh := (endPrices_tail (μ := μ) hab hx hy (sub_pos.mpr hε)).eventually
    (gt_mem_nhds (show (0:ℝ) < p₀/2 by positivity))
  obtain ⟨n,h₁,h₂,h₃⟩ := (hx'.and (hy'.and hh)).exists
  exact (h n).changeEnds h₁ h₂ hε.le (le_of_lt h₃)

end FPP3
