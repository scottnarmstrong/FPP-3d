module

public import FPP3.Braids.BoxRepair
public import FPP3.Braids.PathSplice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joining paths confined to a moving tube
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


def FollowsTube (φ : ℚ → BraidSpace) (J : ℝ) (a b : ℚ) (w : RationalTrajectory) : Prop :=
  ∀ l ∈ Icc a b, dist (w l) (φ l) ≤ J

def TubeTravel (X : RationalField) (φ : ℚ → BraidSpace) (J : ℝ)
    (a b : ℚ) (x y : BraidSpace) (C : ℝ) : Prop :=
  ∃ w, w a = x ∧ w b = y ∧ FollowsTube φ J a b w ∧ ActionLe X w (Icc a b) a b C

theorem FollowsTube.sub (h : FollowsTube φ J a b w) (hs : a ≤ s) (ht : t ≤ b) :
    FollowsTube φ J s t w := fun i hi => h i (Icc_subset_Icc hs ht hi)

theorem TubeTravel.raise (h : TubeTravel X φ J a b x y C) (hc : C ≤ D) :
    TubeTravel X φ J a b x y D := by
  obtain ⟨w,ha,hb,hw,he⟩ := h
  exact ⟨w,ha,hb,hw,he.raise hc⟩

theorem TubeTravel.lower (h : TubeTravel X φ J a b x y C) (hl : FieldLe Y X) :
    TubeTravel Y φ J a b x y C := by
  obtain ⟨w,ha,hb,hw,he⟩ := h
  exact ⟨w,ha,hb,hw,hl.action he⟩

theorem tubeTravel_self (X : RationalField) (φ : ℚ → BraidSpace)
    (hJ : 0 ≤ J) (a : ℚ) : TubeTravel X φ J a a (φ a) (φ a) 0 :=
  ⟨φ,rfl,rfl,fun _ _ => (dist_self _).trans_le hJ,action_self_zero _ _ _⟩

theorem TubeTravel.join (h : TubeTravel X φ J a s x z D₁)
    (h' : TubeTravel X φ J s b z y D₂) (hx : RationalComposes X)
    (ha : a ≤ s) (hb : s ≤ b) (hd : D₁ + D₂ ≤ C) :
    TubeTravel X φ J a b x y C := by
  obtain ⟨w₁,h₁,h₁',hw₁,he₁⟩ := h
  obtain ⟨w₂,h₂,h₂',hw₂,he₂⟩ := h'
  have he := h₁'.trans h₂.symm
  refine ⟨_,(pathSplice_left s w₁ w₂ ha).trans h₁,(pathSplice_right he hb).trans h₂',?_,
    actionLe_splice hx ha hb he he₁ he₂ hd⟩
  intro i hi
  rcases le_total i s with hh|hh
  · rw [pathSplice_left _ _ _ hh]
    exact hw₁ i ⟨hi.1,hh⟩
  rw [pathSplice_right he hh]
  exact hw₂ i ⟨hh,hi.2⟩

theorem TubeTravel.unchanged (h : TubeTravel X φ J a b x y C)
    (he : SameTimeExterior (s:ℝ) (t:ℝ) X Y) (hab : a ≤ b) (hh : b ≤ s ∨ t ≤ a) :
    TubeTravel Y φ J a b x y C := by
  obtain ⟨w,ha,hb,hw,he'⟩ := h
  exact ⟨w,ha,hb,hw,he.action hab hh he'⟩

end FPP3
