module

public import FPP3.Braids.MovingComparison
public import FPP3.Braids.FailureBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The moving-endpoint comparison outside seven exceptional sets
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

theorem moving_failure [IsFiniteMeasure P] {D : Ω → BraidCost} (hD : ∀ ω, CostComposes (D ω))
    (hr : 0 < r) (hr' : 3*r ≤ c) (hη : η ≤ r) (hH : B ≤ H)
    (hε : 2*(kineticSlope H r * η + 2*(ε/8)) ≤ ε)
    (hC : ∀ t u : ℝ, u-t ∈ Icc (c/2) (2*d) →
      P.real {ω | ¬ HasCrossingBound (D ω) t u B H} ≤ δ/7)
    (hW : ∀ t u : ℝ, u-t ∈ Icc r (2*r) →
      P.real {ω | ¬ HasWindowBound (D ω) t u H (ε/8)} ≤ δ/7) :
    ∀ t u t' u' : ℝ,
      u-t ∈ Icc c d → u'-t' ∈ Icc c d → |t-t'| ≤ η → |u-u'| ≤ η →
      P.real {ω | ¬ HasEndpointModulus (D ω) t u t' u' B η ε} ≤ δ := by
  intro t u t' u' htu htu' ht hu
  obtain ⟨hl,hm,hn,s,v,hts,hvu,h₁,h₂,h₃,h₄⟩ := moving_cuts hr hr' hη htu htu' ht hu
  exact failure_seven (hC _ _ hl) (hC _ _ hm) (hC _ _ hn)
    (hW _ _ h₁) (hW _ _ h₂) (hW _ _ h₃) (hW _ _ h₄)
    (fun ω hA hB hE hF hG hI hJ =>
      moving_comparison (hD ω) hr hts hvu h₁.1 h₂.1 h₃.1 h₄.1 ht hu hH
        hA hB hE hF hG hI hJ hε)

end FPP3
