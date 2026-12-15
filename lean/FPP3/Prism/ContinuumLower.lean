module

public import FPP3.Prism.LinearObstruction
public import FPP3.Prism.SubpowerLinearSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive lower fluctuation exponent in three-dimensional continuum FPP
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
open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem linear_column_contradiction {F : ℝ → ℕ × ℕ × ℕ → ℝ}
    (hc : 0 < c) (hp : 0 < arrayVolume n)
    (h₁ : arrayVolume n * c ≤ signedColumn n J F)
    (h₂ : ∀ {v : ℕ}, 1 ≤ v → v ≤ 3 →
      (∑ x ∈ arrayEntries n J, |F v x|) ≤ arrayVolume n * (c/4)) : False := by
  have hh : |signedColumn n J F - signedColumn n J (fun _ _ => 0)| ≤
      2 * (arrayVolume n * (c/4)) := by
    refine signedColumn_compare_abs fun hv hv' => ?_
    simp only [sub_zero]
    exact h₂ hv hv'
  have hz : signedColumn n J (fun _ _ => 0) = 0 := by simp [signedColumn]
  rw [hz,sub_zero] at hh
  linarith only [h₁,(abs_le.mp hh).2,mul_pos hp hc]

theorem continuum_fluctuation_lower : ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}, IsWhiteNoise W P →
    ∀ f : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ x, 0 ≤ f x) →
    (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ∀ σ : ℝ → ℝ, ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
        n ^ ε ≤ Real.sqrt (variance T P) := by
  intro Ω _ P _ W hW f hpos hrad hf hI σ hσ hb hD hsign
  obtain ⟨a,b,ha,hb⟩ := hb
  obtain ⟨D,hD⟩ := hD
  by_contra hfail
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  obtain ⟨n,Γ,sel,hlarge,hn,hsmall,hm,hxy,hnear,hi,s,H,I,U,_,hs,_,_,hU,c,hc,hobs⟩ :=
    continuum_subpower_linear hW hpos hrad hf hI hσ ha hb hD hsign hfail
  have hsum := subpower_linear_sum hμ hpos hrad hf hI hσ ha hb hD hsign hU
    (by linarith only [hs]) hn hsmall hm hxy hnear hi (c/4) (by positivity)
  obtain ⟨τ,h₁,h₂⟩ := (hobs.and hsum).exists
  obtain ⟨j,hl,hu,hn₀,hL⟩ := (h₁.and (h₂.and ((hn.eventually (eventually_ge_atTop 100)).and
    ((tendsto_log_atTop.comp hn).eventually (eventually_ge_atTop 2048))))).exists
  have hK : 20 ≤ scaleCount (n j) := by
    have hK' := (scaleCount_comparison ((exp_pos _).trans_le (hlarge j)) hL).1
    have h20 : (20 : ℝ) ≤ scaleCount (n j) :=
      le_trans (by norm_num : (20:ℝ) ≤ 2048) (le_trans hL hK')
    exact_mod_cast h20
  exact linear_column_contradiction hc (arrayVolume_pos hn₀ hK) hl hu

end FPP3
