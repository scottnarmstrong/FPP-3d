module

public import FPP3.Braids.RouteCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The product law under deterministic exchanges of slabs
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

noncomputable abbrev fieldPairLaw (ν : ProbabilityMeasure RationalField) :=
  (ν : Measure RationalField).prod (ν : Measure RationalField)

def exchangeFields (S : Finset (Fin N)) (V : RationalField × RationalField)
    (i : Fin N) : RationalField :=
  if i ∈ S then V.2 else V.1

noncomputable def exchangeRows (τ : ℕ → ℚ) (S : Finset (Fin N))
    (V : RationalField × RationalField) : Fin N → RationalField :=
  fun i => timeRows τ N (exchangeFields S V i) i

theorem exchange_distribution (hν : RationalIndependent ν) (hτ : StrictMono τ)
    (S : Finset (Fin N)) :
    MeasurePreserving (exchangeRows τ S) (fieldPairLaw ν)
      (Measure.pi (slabLaw ν τ N)) := by
  have ht := row_law hν hτ N
  have he := measurePreserving_swap_outside (slabLaw ν τ N) (S : Set (Fin N))
  rw [Measure.infinitePi_eq_pi] at he
  have hh := measurePreserving_snd.comp (he.comp (ht.prod ht))
  have hm : exchangeRows τ S =
      fun V => resample (S : Set (Fin N)) (timeRows τ N V.2) (timeRows τ N V.1) := by
    funext V i
    by_cases hi : i ∈ S <;> simp [exchangeRows,exchangeFields,resample,hi]
  rw [hm]
  exact hh

def exchangeRoute (τ : ℕ → ℚ) (S : Finset (Fin N)) (E : Set BraidSpace) (L : Set BraidPair)
    (D : ℝ) : Set (RationalField × RationalField) :=
  {V | rowRoute τ E L D (exchangeFields S V)}

theorem exchangeRoute_eq (τ : ℕ → ℚ) (S : Finset (Fin N)) (E : Set BraidSpace)
    (L : Set BraidPair) (D : ℝ) :
    exchangeRoute τ S E L D = exchangeRows τ S ⁻¹' {F | rowRoute τ E L D F} := by
  ext V
  exact (rowRoute_time_rows τ E L D (exchangeFields S V)).symm

theorem exchangeRoute_probability (hν : RationalIndependent ν) (hτ : StrictMono τ)
    (hE : IsCompact E) (hL : IsClosed L) (S : Finset (Fin N)) (D : ℝ) :
    (fieldPairLaw ν) (exchangeRoute τ S E L D) =
      (ν : Measure RationalField) {X | rowRoute τ E L D (fun _ : Fin N => X)} := by
  have he : {X | rowRoute τ E L D (fun _ : Fin N => X)} =
      timeRows τ N ⁻¹' {F | rowRoute τ E L D F} := by
    ext X
    exact (rowRoute_time_rows τ E L D (fun _ : Fin N => X)).symm
  have hm := (rowRoute_borel hE hL hτ N D).nullMeasurableSet (μ := Measure.pi (slabLaw ν τ N))
  rw [exchangeRoute_eq,he,(exchange_distribution hν hτ S).measure_preimage hm,
    (row_law hν hτ N).measure_preimage hm]

end FPP3
