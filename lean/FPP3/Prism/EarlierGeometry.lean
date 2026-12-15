module

public import FPP3.Prism.EntrySlopeTelescope
public import FPP3.Prism.ArrayBudget
public import FPP3.Prism.EntryNested
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Room for earlier observations within the dyadic array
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

theorem earlier_scales (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B)
    (hη : 1 ≤ η * B^1100) (hη' : η ≤ 1) (hBn : B^11000 ≤ n) :
    lastRow n B η + youngLevel n ≤ scaleCount n ∧
    ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k := by
  have hp : 0 < log n := by linarith
  have hb := hp.trans_le hB
  have hw := log_le_log (by positivity) hBn
  rw [log_pow] at hw
  push_cast at hw
  have hK := (scaleCount_comparison hn hL).1
  have hh := log_le_log (by positivity)
    ((firstDepthIndex_log hn hL).2.trans (pow_le_pow_left₀ hp.le hB 11))
  rw [log_pow,log_pow] at hh
  push_cast at hh
  have hl := mul_le_mul_of_nonneg_left (show 1 / 2 ≤ log 2 by linarith [log_two_gt_d9])
    (Nat.cast_nonneg (α := ℝ) (firstDepthIndex n))
  have hu : 16 * firstDepthIndex n ≤ scaleCount n := by
    have hu' : 16 * ((firstDepthIndex n):ℝ) ≤ ((scaleCount n):ℝ) := by
      linarith only [hw,hK,hh,hl,hp]
    exact_mod_cast hu'
  have hv : 2 * lastRow n B η ≤ scaleCount n := by
    have hv' : 2 * ((lastRow n B η):ℝ) ≤ ((scaleCount n):ℝ) := by
      linarith only [hw,hK,lastRow_bound hn hL hB hη hη',hp]
    exact_mod_cast hv'
  unfold youngLevel
  refine ⟨by omega,fun k hk => ?_⟩
  have hh' := (mem_exposureLevels.mp hk).1
  omega

theorem earlier_radius (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hx : x ∈ olderEntries n J d) (hr : d < youngLevel n) :
    entryRadius n (olderEntry 1 x) = entryRadius n x := by
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
  have hh := hd _ (mem_arrayEntries.mp hy).2.1
  exact olderEntry_radius (by unfold olderEntry; dsimp only; omega)

theorem earlier_strip (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hx : x ∈ olderEntries n J d) (hr : d < youngLevel n) :
    entryStrip (M := M) l n ψ β (olderEntry 1 x) = entryStrip l n ψ β x := by
  unfold entryStrip
  rw [olderEntry_plane,earlier_radius hd hx hr]

theorem earlier_bound (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hW : ∀ x ∈ arrayEntries n J, W ≤ entryRadius n x)
    (hx : x ∈ olderEntries n J d) (hr : d ≤ youngLevel n) :
    W ≤ entryRadius n x := by
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
  have hh := hd _ (mem_arrayEntries.mp hy).2.1
  rw [olderEntry_radius (by omega)]
  exact hW y hy

theorem earlier_zero (n : ℝ) (J : ℕ) :
    olderEntries n J 0 = arrayEntries n J := by
  ext x
  simp [olderEntries,olderEntry_zero]

end FPP3
