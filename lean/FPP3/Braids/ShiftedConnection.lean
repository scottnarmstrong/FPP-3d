module

public import FPP3.Braids.ShiftedTree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential controls and deterministic shifts for two orientations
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

theorem shifted_connection (hm : 1 ≤ m) (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hE : 0 ≤ E) (hw : w^2 ≤ t*E)
    (he : ‖e‖ = 1) (hB : ChordBox B x e t w) (hp : p + t • e = x) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (connectionBudget m ρ b 0 * (A*t^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ z ∈ B, X.passTime ω p z - ⟪z - p, e⟫ ≤ U ω + E := by
  have hκ : 1 ≤ A*t^χ := one_le_mul_of_one_le_of_one_le hA
    (one_le_rpow (by linarith only [ht]) (hρ.le.trans hχ))
  exact shifted_tree hm (zero_lt_one.trans_le hA) hρ hχ h ht ht' hκ hb hb' hE hw he
    (hp.symm ▸ hB.1) hB.2.1 (chordBox_line hB hp)

theorem shifted_connection_neg (hm : 1 ≤ m) (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hE : 0 ≤ E) (hw : w^2 ≤ t*E)
    (he : ‖e‖ = 1) (hB : ChordBox B x e t w) (hp : p + t • (-e) = x) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (connectionBudget m ρ b 0 * (A*t^χ)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ z ∈ B, X.passTime ω p z + ⟪z - p, e⟫ ≤ U ω + E := by
  obtain ⟨U,hU,hU',hh⟩ := shifted_connection hm hA hρ hχ h ht ht' hb hb' hE hw
    (by rwa [norm_neg] : ‖-e‖ = 1) (chordBox_neg hB) hp
  exact ⟨U,hU,hU',by simpa only [inner_neg_right,sub_neg_eq_add] using hh⟩

end FPP3
