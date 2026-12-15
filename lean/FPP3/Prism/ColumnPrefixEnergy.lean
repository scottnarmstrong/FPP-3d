module

public import FPP3.Prism.ArrayEntries
public import FPP3.Prism.PrefixChargeBounds
public import FPP3.Prism.TripSequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform column cost from the information per scale
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}

theorem sum_tripInformation_le (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (hi : informationPerScale μ f σ n Γ sel ≤ 1) :
    (∑ i ∈ planeIndices n, tripInformation μ f σ n (tripMesh n) Γ sel i) ≤
      arrayVolume n * 20 := by
  have hp : (0 : ℝ) < (planeIndices n).card :=
    Nat.cast_pos.mpr (planeIndices_nonempty hn).card_pos
  have hk : (0 : ℝ) < scaleCount n := Nat.cast_pos.mpr (by omega)
  have hc : (scaleCount n : ℝ) ≤ 20 * (exposureLevels n).card := by
    exact_mod_cast (exposureLevels_card hK).1
  unfold informationPerScale at hi
  refine ((div_le_iff₀ hp).mp ((div_le_iff₀ hk).mp hi)).trans ?_
  rw [one_mul,arrayVolume]
  calc
    _ ≤ (20 : ℝ) * (exposureLevels n).card * (planeIndices n).card :=
      mul_le_mul_of_nonneg_right hc hp.le
    _ = _ := by ring

theorem arrayEntries_prefixEnergy (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) (hJ : J ≤ scaleCount n) (hβ' : β ≤ 3)
    (hi : informationPerScale μ f σ n Γ sel ≤ 1) :
    (∑ x ∈ arrayEntries n J, prefixEnergy μ U l f σ (tripMesh n) n Γ sel (entryPlane n x) 1 (β+1) 0 x.2.2 x.2.1) ≤
      arrayVolume n * 2560 := by
  rw [sum_arrayEntries]
  calc
    _ ≤ ∑ i ∈ planeIndices n, 128 * tripInformation μ f σ n (tripMesh n) Γ sel i := by
      refine Finset.sum_le_sum fun i _ => ?_
      have he := prefixEnergy_sum (u := tripMesh n) (Γ := Γ) (t := planeStart n + i)
        hμ hU hf hσ ha hb hsel zero_lt_one le_rfl hJ (by linarith only [hβ'] : β+1 ≤ 4) 0
      refine he.trans_eq ?_
      change 32*((0:ℕ)+1:ℝ) * (4 * tripInformation μ f σ n (tripMesh n) Γ sel i) = _
      ring
    _ ≤ _ := by
      rw [← Finset.mul_sum]
      linarith only [sum_tripInformation_le hn hK hi]

end FPP3
