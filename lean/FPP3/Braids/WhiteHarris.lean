module

public import FPP3.Braids.WhitePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Harris association for white-noise events ordered by positive tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {E J Ω : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
    [MeasurableSpace Ω] {P : Measure Ω} {W : Ω → WhiteNoiseConfig E}
    {n : ℕ} {ψ : Fin n → 𝓓((⊤ : Opens E), ℝ)}
variable {ι : Type*} {F G : ι → 𝓓((⊤ : Opens E), ℝ)} {a : ℝ}


theorem white_harris [Countable ι] [FiniteDimensional ℝ E] [StandardBorelSpace Ω]
    (hW : IsWhiteNoise W P) (a : ℝ)
    (hF : ∀ i z, 0 ≤ F i z) (hG : ∀ i z, 0 ≤ G i z)
    {A B : Set Ω} (hA : MeasurableSet A) (hB : MeasurableSet B)
    (ha : LowerObservation (fun ω i => a * W ω (F i)) A)
    (hb : LowerObservation (fun ω i => a * W ω (G i)) B) :
    P.real A * P.real B ≤ P.real (A ∩ B) := by
  let : IsProbabilityMeasure P := isProbabilityMeasure hW
  let U := fun b : Bool => if b then F else 0
  let V := fun b : Bool => if b then 0 else G
  let A' := fun b : Bool => if b then A else univ
  let B' := fun b : Bool => if b then univ else B
  have hc : commonEvent A' B' = A ∪ B := by
    ext x
    simp [commonEvent,A',B',or_comm]
  have hp : pairedEvent A' B' = {z | z.1 ∈ A ∨ z.2 ∈ B} := by
    ext z
    simp [pairedEvent,A',B',or_comm]
  apply harris_of_union hB
  rw [← hc,← hp]
  refine white_pair (F := U) (G := V) hW a ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · intro j i z
    cases j <;> simp [U,hF]
  · intro j i z
    cases j <;> simp [V,hG]
  · intro j i i' z
    cases j <;> simp [U,V]
  · intro j
    cases j <;> simp [A',hA]
  · intro j
    cases j <;> simp [B',hB]
  · intro j
    cases j
    · exact fun _ _ _ _ => mem_univ _
    · exact ha
  · intro j
    cases j
    · exact hb
    · exact fun _ _ _ _ => mem_univ _

end FPP3
