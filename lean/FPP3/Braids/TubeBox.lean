module

public import FPP3.Braids.TubeParents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The complete random error for one confinement box
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

noncomputable def tubeBoxBudget (m : ℕ) (b D C₀ : ℝ) : ℝ :=
  2 * (connectionBudget m (3/10) b (256*(m:ℝ)) * D) + 2 * (boxL m C₀ * D)

theorem tubeBoxBudget_pos (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D) (hC : 1 ≤ C₀) :
    0 < tubeBoxBudget m b D C₀ := by
  have hc := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hC))
  have hd := zero_lt_one.trans_le hD
  have ht := connectionBudget_pos m (by norm_num : (0:ℝ) < 3/10) hb
    (by positivity : 0 ≤ 256*(m:ℝ))
  unfold tubeBoxBudget
  positivity

theorem tube_box (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hC : 1 ≤ C₀) (hL : boxL m C₀*n ≤ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ)) (hε : 2*√m*W ≤ n/500)
    (hW : 0 < W) (hWn : W ≤ n)
    (hr : 0 ≤ r) (hr' : r ≤ 2*n)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m)
    (hjk : jk ∈ boxIndex m n W C₀) (A' : ℝ) :
    IsOs X.P 1 (tubeBoxBudget m b D C₀ * (A*n^χ))
      (Proofs.Localization.boxError X g n r W C₀ 0 10 A' jk) := by
  have hn₀ : 0 < n := by linarith only [hn]
  have hc := one_le_boxL (m := m) (zero_le_one.trans hC)
  have hn' := (le_mul_of_one_le_left hn₀.le hc).trans hL
  obtain ⟨hp,hq⟩ := tube_trees hm hA hD hχ hχ' h hn hn' hb hb' hWQ hW hε g C₀ jk
  obtain ⟨hf,hg⟩ := tube_parents hm hA hD hχ hχ' h hn hC hL hW hWn hr hr' g hjk A'
  have ht := connectionBudget_pos m (by norm_num : (0:ℝ) < 3/10) hb
    (by positivity : 0 ≤ 256*(m:ℝ))
  have ha := zero_lt_one.trans_le hA
  have hd := zero_lt_one.trans_le hD
  have hc₀ := zero_lt_one.trans_le hc
  unfold tubeBoxBudget
  rw [add_mul,mul_assoc 2,mul_assoc 2]
  exact isOs_boxError X g (by positivity) (by positivity) hp hq hf hg

end FPP3
