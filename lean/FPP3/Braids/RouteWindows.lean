module

public import FPP3.Braids.JointActionTests
public import FPP3.Braids.BlockStarts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact families of routes through a sequence of slabs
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}

abbrev RouteData (N : ℕ) := (ℕ → BraidSpace) × (Fin N → RationalTrajectory)

def routeWindow (τ : ℕ → ℚ) (E : Set BraidSpace) (L : Set BraidPair)
    (J : Fin N → ℕ) : Set (RouteData N) :=
  ((Set.pi univ (fun _ : ℕ => E)) ×ˢ
    Set.pi univ (fun j : Fin N => pathWindow (Icc (τ j.val) (τ (j.val+1))) E (J j) (J j))) ∩
  ({z | (z.1 0,z.1 N) ∈ L} ∩
    {z | ∀ j : Fin N, z.2 j (τ j.val) = z.1 j.val ∧ z.2 j (τ (j.val+1)) = z.1 (j.val+1)})

theorem routeWindow_compact (hE : IsCompact E) (hL : IsClosed L)
    (τ : ℕ → ℚ) (J : Fin N → ℕ) : IsCompact (routeWindow τ E L J) := by
  refine ((isCompact_univ_pi (fun _ : ℕ => hE)).prod
    (isCompact_univ_pi (fun j : Fin N => pathWindow_compact hE.isClosed
      (Icc (τ j.val) (τ (j.val+1))) (J j) (J j)))).inter_right ?_
  refine IsClosed.inter ?_ (closed_all fun j => IsClosed.inter ?_ ?_)
  · exact hL.preimage (show Continuous (fun z : RouteData N => (z.1 0,z.1 N)) from
      by fun_prop)
  · exact isClosed_eq ((continuous_apply _).comp ((continuous_apply j).comp continuous_snd))
      ((continuous_apply _).comp continuous_fst)
  exact isClosed_eq ((continuous_apply _).comp ((continuous_apply j).comp continuous_snd))
    ((continuous_apply _).comp continuous_fst)

def windowRoutes (τ : ℕ → ℚ) (E : Set BraidSpace) (L : Set BraidPair)
    (J : Fin N → ℕ) (D₀ : Fin N → ℝ) (Y₀ : Fin N → Ω → RationalField) : Set Ω :=
  actionTests (routeWindow τ E L J) (fun j z => z.2 j) Y₀
    (fun j => τ j.val) (fun j => τ (j.val+1)) D₀

theorem windowRoutes_measurable (hE : IsCompact E) (hL : IsClosed L)
    (hτ : StrictMono τ) (hY : ∀ i, ∀ A : Set RationalField, MeasurableSet[spatialActionInfo E] A →
      MeasurableSet (Y₀ i ⁻¹' A)) (J : Fin N → ℕ) (D₀ : Fin N → ℝ) :
    MeasurableSet (windowRoutes τ E L J D₀ Y₀) := by
  refine actionTests_measurable (routeWindow_compact hE hL τ J)
    (f := fun j z => z.2 j) (fun j => (continuous_apply j).comp continuous_snd)
    (fun j => hτ (Nat.lt_succ_self j.val)) ?_ hY D₀
  intro j
  refine ⟨J j,J j,by positivity,?_⟩
  rintro _ ⟨z,hz,rfl⟩
  exact hz.1.2 j (mem_univ _)

end FPP3
