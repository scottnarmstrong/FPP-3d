module

public import FPP3.Prism.FullRectangle
public import FPP3.Prism.EarlierBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighted information for every earlier observation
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
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}

theorem full_prefixInformation_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n) (m : ℕ) :
    (∑ k ∈ Finset.range (scaleCount n), ∑ j ∈ Finset.range (J+1), prefixInformation μ U l f σ u n Γ sel t ρ m j k) ≤
      2240000*((m:ℝ)+1)^2 * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  exact full_weighted_rectangle hμ (cellFamily_orthogonal hU) (boxPoint l)
    (t+10) hρ hρ' (planePast 1 (1*t+12)) hy t m hJ

theorem earlier_information_rate (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hJ : J + youngLevel n ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (hr : d ≤ youngLevel n) (hZ : 0 ≤ Z)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card*(((scaleCount n):ℝ)*Z)) :
    (∑ x ∈ olderEntries n J d, prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤
      arrayVolume n * (44800000*Z) := by
  refine (earlier_sum_le hJ hK hr (F := fun x =>
    prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1)
    (fun _ => prefixInformation_nonneg _ _ _ _ _ _ _ _ _ _ _ _ _ _)).trans ?_
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i _ =>
    full_prefixInformation_sum (t := (planeStart n+i)) (Γ := Γ) (u := u) hμ hU hf hσ ha hb hsel
      zero_lt_one le_rfl (J := scaleCount n) le_rfl 0
  rw [← Finset.mul_sum] at hh
  have he := (heatBudget_scales hK (J := J) (by omega)).2.1
  have hi := hinfo.trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right he hZ)
    (Nat.cast_nonneg (α := ℝ) (planeIndices n).card))
  refine hh.trans ((mul_le_mul_of_nonneg_left hi (by positivity)).trans_eq ?_)
  unfold arrayVolume
  simp only [Nat.cast_zero]
  ring

end FPP3
