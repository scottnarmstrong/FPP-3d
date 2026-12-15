module

public import FPP3.Prism.TerminalSlopeGap
public import FPP3.Prism.ObservationTelescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dyadic telescope for the cosine of a projected prefix mark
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
variable {K : ℝ} {X : Finset (ℕ × ℕ × ℕ)}
    {g₁ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}
    {g₂ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → (BoxGrid M → ℝ) → BoxGrid M → ℝ}
variable {g₃ : ℕ × ℕ × ℕ → CrossingRecord (recordExtent n) (recordExtent n) →
      WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ}

theorem olderEntry_mem (hx : x ∈ olderEntries n J d) :
    olderEntry 1 x ∈ olderEntries n J (d+1) := by
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
  exact Finset.mem_image.mpr ⟨y,hy,(olderEntry_succ _ _).symm⟩

theorem olderEntry_level (hx : x ∈ olderEntries n J d)
    (hd : ∀ k ∈ exposureLevels n, d < k) : 0 < x.2.1 := by
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
  exact Nat.sub_pos_of_lt (hd _ (mem_arrayEntries.mp hy).2.1)

theorem entrySlopeGap_telescope (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hJ : J ≤ scaleCount n) (hd : ∀ k ∈ exposureLevels n, youngLevel n ≤ k)
    (hτ : 0 < τ) (hk : 0 ≤ K) (hE : 0 ≤ E)
    (h₁ : ∀ r ≤ youngLevel n, ∀ x ∈ olderEntries n J r, ∀ d,
      Measurable[crossingInfo 1 (entryPlane n x) 12] (g₁ x d))
    (hK₁ : ∀ r ≤ youngLevel n, ∀ x ∈ olderEntries n J r, ∀ d w, (∑ i, g₁ x d w i^2) ≤ K)
    (hJ₁ : ∀ r ≤ youngLevel n, ∀ x ∈ olderEntries n J r, ∀ d w m i,
      i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ x d w i = 0)
    (hJ₃ : ∀ r < youngLevel n, ∀ x ∈ olderEntries n J r, ∀ d w m i,
      i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m → g₁ (olderEntry 1 x) d w i = 0)
    (hZ : 0 < Z) (hs : (π/2)^2 * (Z * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hi : ∀ r ≤ youngLevel n, (∑ x ∈ olderEntries n J r,
      prefixInformation μ U l f σ u n Γ sel (entryPlane n x) 1 0 x.2.2 x.2.1) ≤ arrayVolume n * Z)
    (he' : ∀ r < youngLevel n, (∑ x ∈ olderEntries n J r,
      entryMarkChange μ U l f σ u n Γ sel g₁ (olderSlope U l n g₁) x) ≤ arrayVolume n * E) :
    (∑ x ∈ arrayEntries n J, |entrySlopeGap μ U l f σ u n Γ sel τ 1 g₁ x|) ≤
      128*(arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*K)*√Z)) +
      8*(arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√Z)) := by
  let Y (d : ℕ) (x) := entrySlopeGap μ U l f σ u n Γ sel τ (exposureVariance d) g₁ (olderEntry d x)
  have hv := arrayVolume_nonneg n
  have he (r) (hr : r ≤ youngLevel n) (k) (hk : k ∈ exposureLevels n) :=
    hr.trans (hd k hk)
  have ht (r) (hr : r < youngLevel n) :
      (∑ x ∈ arrayEntries n J, |Y r x - Y (r+1) x|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*E)*√Z) * √(exposureVariance r) := by
    have hh := entrySlopeGap_older_sum hμ hU hl hf hσ ha hb hsel hτ
      (exposureVariance_bounds r).1 (exposureVariance_bounds r).2
      (fun x hx => olderEntry_level hx (fun k hk => hr.trans_le (hd k hk)))
      (h₁ r hr.le) (fun x hx => h₁ (r+1) hr _ (olderEntry_mem hx))
      hk (hK₁ r hr.le) (fun x hx => hK₁ (r+1) hr _ (olderEntry_mem hx))
      (hJ₁ r hr.le) (hJ₃ r hr) hZ hs (hi r hr.le) (he' r hr)
    rw [sum_olderEntries (he r hr.le)] at hh
    simpa only [Y,olderEntry_succ,← exposureVariance_half] using hh
  let D := youngLevel n
  have hr : D ≤ youngLevel n := le_rfl
  have hu := entrySlopeGap_terminal hμ hU hl hf hσ ha hb hsel hτ
    (exposureVariance_bounds D).1 (exposureVariance_bounds D).2
    (h₁ D hr) hk (hK₁ D hr) (hJ₁ D hr) hZ hs (hi D hr) (olderEntries_card_le n J D hk)
  rw [sum_olderEntries (he D hr)] at hu
  have hf' : (∑ x ∈ arrayEntries n J, |Y D x|) ≤
      arrayVolume n * ((1+34*(16*(π/2)^2*(τ^2+K))*K)*√Z) *
        (((J:ℝ)+1)*√(exposureVariance D)) := by
    refine hu.trans ?_
    have hn : 0 ≤ arrayVolume n * (J:ℝ) * √Z * √(exposureVariance D) := by positivity
    linarith only [hn]
  have hw := observation_telescope (arrayEntries n J) Y hJ (by positivity) (by positivity) ht hf'
  have hp : exposureVariance 0 = 1 := by simp [exposureVariance]
  simpa only [Y,hp,olderEntry_zero] using hw

end FPP3
