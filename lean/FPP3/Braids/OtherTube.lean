module

public import FPP3.Braids.TrackingTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A box separated from a tube leaves every price in that tube unchanged
-/

@[expose] public section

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
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}


def MissesTube (φ : ℚ → BraidSpace) (J : ℝ) (t r : ℚ) (z : BraidSpace) (W : ℝ) : Prop :=
  ∀ l ∈ Icc t (t+r), J+4*W < dist (φ l) z

theorem BoxOutcome.unchanged (h : BoxOutcome X Y t r z W Q R H B)
    (hm : MissesTube φ J t r z W) (hab : a ≤ b) :
    TubeTravel Y φ J a b x y C ↔ TubeTravel X φ J a b x y C := by
  refine ⟨?_,fun hw => hw.lower h.1⟩
  rintro ⟨w,ha,hb,hf,hw⟩
  rcases h.2.1.symm.split hab hw with hl|⟨d,e,D,hs⟩
  · exact ⟨_,ha,hb,hf,hl⟩
  have hd := hm d ⟨hs.1.1,hs.1.2.1.le.trans hs.1.2.2.1⟩
  have he := hf d ⟨hs.2.1,hs.1.2.1.le.trans hs.2.2.1⟩
  exact False.elim (hd.not_ge ((dist_triangle_left _ _ (w d)).trans
    (add_le_add he hs.1.2.2.2.1)))

theorem TracksTube.preserve (h : TracksTube X φ J a c₀ b r P₀ Q T₀ D)
    (ho : BoxOutcome X Y t r z W Q R H B)
    (hm : MissesTube φ J t r z W) (ha : a ≤ c₀) :
    TracksTube Y φ J a c₀ b r P₀ Q T₀ D := by
  refine ⟨?_,h.2.1.lower ho.1,fun C hc => h.2.2 C ((ho.unchanged hm ha).mp hc)⟩
  intro s hs y C hw
  exact (h.1 s hs y C ((ho.unchanged hm (ha.trans hs.1)).mp hw)).lower ho.1

theorem TubePrice.early (h : TubePrice X φ J a c₀ T₀ D)
    (ho : BoxOutcome X Y t r z W Q R H B) (ha : a ≤ c₀) (hc : c₀ ≤ t) :
    TubePrice Y φ J a c₀ T₀ D :=
  ⟨h.1.lower ho.1,fun C hC => h.2 C
    (hC.unchanged ho.2.1.symm.2.2.2.2.1 ha (Or.inl hc))⟩

end FPP3
