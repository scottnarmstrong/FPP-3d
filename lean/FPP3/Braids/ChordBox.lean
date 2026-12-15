module

public import FPP3.Braids.CanonicalTree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometry of boxes close to a given line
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
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}

def ChordBox (B : Set (Pt m)) (x e : Pt m) (t w : ℝ) : Prop :=
  IsRectBox B x ∧ (∀ z ∈ B, ∀ z' ∈ B, dist z z' ≤ t / 8) ∧
  ∀ z ∈ B, ∃ r : ℝ, dist z (x + r • e) ≤ w

theorem chordBox_center (h : ChordBox B x e t w) : x ∈ B := by
  obtain ⟨g,d₀,d,hd₀,hd,hg,he⟩ := h.1
  rw [he]
  refine ⟨0,⟨?_,?_⟩,hg⟩
  · simpa using hd₀
  · intro i
    simpa using hd i

theorem chordBox_of_radius (hB : IsRectBox B x) (h : ∀ z ∈ B, dist z x ≤ w)
    (ht : 16*w ≤ t) (e : Pt m) : ChordBox B x e t w := by
  refine ⟨hB,?_,?_⟩
  · intro z hz z' hz'
    have h' := dist_triangle z x z'
    rw [dist_comm x z'] at h'
    linarith only [h',h z hz,h z' hz',ht]
  · intro z hz
    exact ⟨0,by simpa using h z hz⟩

theorem chordBox_neg (h : ChordBox B x e t w) : ChordBox B x (-e) t w := by
  refine ⟨h.1,h.2.1,fun z hz => ?_⟩
  obtain ⟨r,hr⟩ := h.2.2 z hz
  exact ⟨-r,by simpa using hr⟩

theorem chordBox_line (h : ChordBox B x e t w) (hp : p + t • e = x) :
    ∀ z ∈ B, infDist z (Set.range fun s : ℝ => p + s • e) ≤ w := by
  intro z hz
  obtain ⟨r,hr⟩ := h.2.2 z hz
  refine (infDist_le_dist_of_mem (y := x + r • e) ?_).trans hr
  exact ⟨t+r,by simp [add_smul,← add_assoc,hp]⟩

theorem chordBox_perp (h : ChordBox B x e t w) (he : ‖e‖ = 1) (z : Pt m) (hz : z ∈ B) :
    ‖perp e (z-x)‖ ≤ w := by
  obtain ⟨r,hr⟩ := h.2.2 z hz
  apply (norm_perp_le_infDist he x z).trans
  exact (infDist_le_dist_of_mem (show x + r • e ∈ Set.range (fun s : ℝ => x + s • e)
    from ⟨r,rfl⟩)).trans hr

end FPP3
