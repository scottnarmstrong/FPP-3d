module

public import FPP3.Braids.ExchangeRestriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent pairs of restricted fields in successive blocks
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
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

noncomputable def pairRestriction (s t : ℝ) :
    RationalField × RationalField → RationalField × RationalField :=
  Prod.map (restrictRational s t) (restrictRational s t)

theorem pairRestriction_measurable (s t : ℝ) : Measurable (pairRestriction s t) :=
  (restrictRational_continuous s t).measurable.prodMap
    (restrictRational_continuous s t).measurable

noncomputable def pairRows (τ : ℕ → ℚ) (N : ℕ) (i : Fin N) :
    RationalField × RationalField → RationalField × RationalField :=
  pairRestriction (τ i.val) (τ (i.val+1))

theorem pairRows_measurable (τ : ℕ → ℚ) (N : ℕ) (i : Fin N) : Measurable (pairRows τ N i) :=
  pairRestriction_measurable _ _

theorem pairRows_law (hi : RationalIndependent ν) (hτ : StrictMono τ) (N : ℕ) :
    MeasurePreserving (fun V i => pairRows τ N i V) (fieldPairLaw ν)
      (Measure.pi (fun i => (slabLaw ν τ N i).prod (slabLaw ν τ N i))) := by
  have ht := row_law hi hτ N
  have hh := measurePreserving_arrowProdEquivProdArrow RationalField RationalField (Fin N)
    (slabLaw ν τ N) (slabLaw ν τ N)
  exact (MeasurePreserving.symm _ hh).comp (ht.prod ht)

theorem pairRows_independent (hi : RationalIndependent ν) (hτ : StrictMono τ) (N : ℕ) :
    iIndepFun (pairRows τ N) (fieldPairLaw ν) := by
  refine (iIndepFun_iff_map_fun_eq_pi_map
    (fun i => (pairRows_measurable τ N i).aemeasurable)).mpr ?_
  rw [(pairRows_law hi hτ N).map_eq]
  congr 1
  funext i
  have hh : MeasurePreserving (restrictRational (τ i.val) (τ (i.val+1)))
      (ν : Measure RationalField) (slabLaw ν τ N i) :=
    ⟨(restrictRational_continuous _ _).measurable,rfl⟩
  exact (hh.prod hh).map_eq.symm

noncomputable def pairTranslate (a : ℚ) (p : BraidSpace) :
    RationalField × RationalField → RationalField × RationalField :=
  Prod.map (translateRational a p) (translateRational a p)

theorem pairTranslate_preserving (hν : RationalStationary ν) (a : ℚ) (p : BraidSpace) :
    MeasurePreserving (pairTranslate a p) (fieldPairLaw ν) (fieldPairLaw ν) :=
  (hν a p).prod (hν a p)

theorem pairTranslate_restrict (a b : ℚ) (p : BraidSpace) (V : RationalField × RationalField) :
    pairTranslate a p (pairRestriction a b V) =
      pairRestriction 0 (((b-a:ℚ):ℝ)) (pairTranslate a p V) := by
  rcases V with ⟨X,Y⟩
  simp only [pairTranslate,pairRestriction,Prod.map_apply,translate_restriction,Rat.cast_sub]

end FPP3
