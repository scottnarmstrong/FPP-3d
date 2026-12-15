module

public import FPP3.Braids.ShiftedConnection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Four short connections with a separate curvature allowance
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}
variable {E Q H D c d ε R : ℝ} {N : ℕ}

theorem shifted_projection (hm : 1 ≤ m) (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hE : 0 ≤ E) (hw : w^2 ≤ t*E)
    (he : ‖e‖ = 1) (hxy : y-x = s • e) (hts : 16*t ≤ s)
    (hB : ChordBox B x e t w) (hB' : ChordBox B' y e t w) :
    ∃ (p q p' q' : Pt m) (U : X.Ω → ℝ),
      dist p q = s+2*t ∧ dist p' q' = s-2*t ∧
      IsOs X.P 1 (4 * (connectionBudget m ρ b 0 * (A*t^χ))) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B',
        |X.passTime ω u v - ⟪v-u,e⟫| ≤ U ω + 4*E +
          (|X.passTime ω p q - dist p q| + |X.passTime ω p' q' - dist p' q'|) := by
  have ht₀ : 0 < t := by linarith only [ht]
  obtain ⟨p,q,p',q',hl,hr,hl',hr',ha,hc,hd,hf⟩ := chord_extensions he hxy ht₀ hts
  obtain ⟨U,hU,hU',h₁⟩ := shifted_connection hm hA hρ hχ h ht ht' hb hb' hE hw he hB ha
  obtain ⟨V,hV,hV',h₂⟩ := shifted_connection_neg hm hA hρ hχ h ht ht' hb hb' hE hw he hB hc
  obtain ⟨Y,hY,hY',h₃⟩ := shifted_connection_neg hm hA hρ hχ h ht ht' hb hb' hE hw he hB' hd
  obtain ⟨Z,hZ,hZ',h₄⟩ := shifted_connection hm hA hρ hχ h ht ht' hb hb' hE hw he hB' hf
  have hp := mul_pos (connectionBudget_pos m hρ hb (le_refl 0))
    (mul_pos (zero_lt_one.trans_le hA) (rpow_pos_of_pos ht₀ χ))
  have hs := isOs_add (isOs_add hU hV hp hp) (isOs_add hY hZ hp hp)
    (add_pos hp hp) (add_pos hp hp)
  have heq (k : ℝ) : k+k+(k+k) = 4*k := by ring
  rw [heq] at hs
  refine ⟨p,q,p',q',_,hl,hr,hs,fun ω =>
    add_nonneg (add_nonneg (hU' ω) (hV' ω)) (add_nonneg (hY' ω) (hZ' ω)),?_⟩
  intro ω u hu v hv
  refine (projected_chord hb' ω hl' hr'
    (add_nonneg (hU' ω) hE) (add_nonneg (hV' ω) hE)
    (add_nonneg (hY' ω) hE) (add_nonneg (hZ' ω) hE)
    (h₁ ω u hu) (h₂ ω u hu) (h₃ ω v hv) (h₄ ω v hv)).trans_eq ?_
  ring

end FPP3
