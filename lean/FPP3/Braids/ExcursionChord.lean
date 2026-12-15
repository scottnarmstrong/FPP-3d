module

public import FPP3.Braids.ExcursionCost
public import FPP3.Braids.LocalChord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement for ordinary chords and chords across a single lowered box
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}


theorem exact_chord (hX : RationalComposes X) (hab : a < b) (x y : BraidSpace) :
    ∃ w, w a = x ∧ w b = y ∧ ChordSlack X a b 0 w := by
  obtain ⟨g,ha,hb,hg⟩ := rational_geodesic hX a b hab x y
  refine ⟨fun l => (g l).1,by simp [ha],by simp [hb],?_⟩
  intro i j hi hij hj
  rw [rationalCost_apply _ hij,add_zero]
  have he := hg i ⟨hi,hij.le.trans hj⟩ j ⟨hi.trans hij.le,hj⟩ hij
  exact actionLe_of_budget ⟨fun l => (g l).2,(show _ = _ from he).ge,
    geodesic_fitsBudget (hg.sub hi hj)⟩

theorem CylinderError.short_chord (h : CylinderError X a b z (3*H) M)
    (hH : 0 < H) (hM : 0 ≤ M) (ht : 4*M*((b:ℝ)-a) ≤ H^2)
    (hY : RegularField Y) (hle : FieldLe Y X)
    (he : SameSpatialActions (ball z (H/4))ᶜ Y X)
    (hab : a < b) (hx : dist x z ≤ H/2) (hy : dist y z ≤ H/2) :
    ∃ w, w a = x ∧ w b = y ∧ (∀ i ∈ Icc a b, dist (w i) z ≤ 3*H) ∧
      ActionLe Y w (Icc a b) a b (rationalCost Y a b x y) := by
  obtain ⟨w,ha,hb,hw⟩ := exact_chord hY.1 hab x y
  have hc := hw _ _ le_rfl hab le_rfl
  rw [ha,hb,add_zero] at hc
  exact ⟨_,ha,hb,h.no_excursion hH hM ht hY.2.1 hle he hab (ha.symm ▸ hx) (hb.symm ▸ hy) hw,hc⟩

theorem CylinderError.ordinary_chord (h : CylinderError X a b z (3*H) M)
    (hH : 0 < H) (hM : 0 ≤ M) (ht : 4*M*((b:ℝ)-a) ≤ H^2)
    (hX : RegularField X) (hab : a < b) (hx : dist x z ≤ H/2) (hy : dist y z ≤ H/2) :
    ∃ w, w a = x ∧ w b = y ∧ (∀ i ∈ Icc a b, dist (w i) z ≤ 3*H) ∧
      ActionLe X w (Icc a b) a b (kinetic ((b:ℝ)-a) x y + M) := by
  obtain ⟨w,ha,hb,hw,hc⟩ := h.short_chord hH hM ht hX
    (fun _ _ => le_rfl) (fun _ _ _ _ _ _ _ _ => Iff.rfl) hab hx hy
  exact ⟨_,ha,hb,hw,hc.raise (h.upper le_rfl hab le_rfl
    (hx.trans (by linarith only [hH])) (hy.trans (by linarith only [hH])))⟩

end FPP3
