module

public import FPP3.Braids.TubeParameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Both orientations of the confinement boxes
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
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

theorem tube_trees (hm : 1 ≤ m) (hA : 1 ≤ A) (hD : 1 ≤ D)
    (hχ : 3/10 ≤ χ) (hχ' : χ ≤ 1) (h : ProfileScale X (D*A) χ L)
    (hn : 256 ≤ n) (hn' : n ≤ L) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hWQ : W^2 = n*(A*n^χ))
    (hW : 0 < W) (hε : 2*√m*W ≤ n/500)
    (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (C₀ : ℝ) (jk : ℕ × (Fin m → ℤ)) :
    IsOs X.P 1 ((connectionBudget m (3/10) b (256*(m:ℝ)) * D) * (A*n^χ)) (treePlus X g n W C₀ jk) ∧
    IsOs X.P 1 ((connectionBudget m (3/10) b (256*(m:ℝ)) * D) * (A*n^χ)) (treeMinus X g n W C₀ jk) := by
  have hn₀ : 0 ≤ n := by linarith only [hn]
  have hB := isRectBox_box g (C₀ := C₀) hn₀ hW.le jk
  have hd := box_diam g (C₀ := C₀) hW.le hε jk
  constructor
  · exact tube_tree hm hA hD hχ hχ' h hn hn' hb hb' hWQ
      (by rw [norm_neg,norm_frameDir] : ‖-frameDir g‖ = 1)
      (by rw [plusPt_add]; exact hB) hd
      (fun _ hz => infDist_line_plus_le g hW.le jk hz)
  · exact tube_tree hm hA hD hχ hχ' h hn hn' hb hb' hWQ (norm_frameDir g)
      (by rw [minusPt_add]; exact hB) hd
      (fun _ hz => infDist_line_minus_le g hW.le jk hz)

end FPP3
