module

public import FPP3.Braids.MarkConnections
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Replacing a middle segment while preserving the original prefix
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


theorem splice_connection (hX : RationalComposes X) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (hl : ActionLe X w (Icc 0 a) 0 a D₁)
    (hc : rationalCost X a b (w a) (w' b) ≤ D₂)
    (hr : ActionLe X w' (Icc b 1) b 1 D₃) (hD : D₁+D₂+D₃ ≤ D) :
    ∃ f, (Icc 0 a).EqOn w f ∧ ActionLe X f (Icc 0 1) 0 1 D := by
  rw [rationalCost_apply _ hab] at hc
  obtain ⟨g,hg,hg',hg''⟩ := (rational_action_min hX hab _ _ _).mp hc
  have he : pathSplice a w g b = w' b := (pathSplice_right hg.symm hab.le).trans hg'
  refine ⟨_,?_,actionLe_splice hX (ha.trans hab.le) hb he
    (actionLe_splice hX ha hab.le hg.symm hl hg'' le_rfl) hr hD⟩
  intro l hi
  exact ((pathSplice_left _ _ _ (hi.2.trans hab.le)).trans
    (pathSplice_left _ _ _ hi.2)).symm

theorem RenewedBand.route (h : RenewedBand X Y a b U C) (hz : RationalComposes Z₀)
    (hl : FieldLe Z₀ Y) (ha : 0 ≤ a) (has : a < s) (hs : s ≤ b) (hb : b ≤ 1)
    (hx : CylinderError X a b z R M)
    (hw : ActionLe X w (Icc 0 1) 0 1 D)
    (h₁ : dist (w a) z ≤ R) (h₂ : dist (w s) z ≤ R)
    (hc : rationalCost Z₀ a s (w a) (w s) ≤ K) :
    ∃ f, (Icc 0 a).EqOn w f ∧ ActionLe Z₀ f (Icc 0 1) 0 1 (D+M+K+C) := by
  have hs' := hs.trans hb
  obtain ⟨P,hP,hp⟩ := (actionLe_interval_iff zero_le_one).mp hw
  have hL := hl.action (h.2.2.1.action ha (Or.inl le_rfl)
    (hp.segment le_rfl (has.le.trans hs')))
  have hM := hx.lower le_rfl has hs h₁ h₂ (hp.segment ha hs')
  have hp' := kineticLink_nonneg w has.le
  obtain ⟨g,hg,hR⟩ := h.2.2.2.1 _ _ hs' _ _ (hp.segment (ha.trans has.le) le_rfl)
  exact splice_connection hz ha has hs' hL (by rwa [hg.1] : rationalCost Z₀ a s (w a) (g s) ≤ K)
    (hl.action hR) (by linarith only [hM,hP,hp'])

def PrefixSaving (X Y : RationalField) (ℓ : ℝ) (p : BraidSpace) (a : ℚ)
    (τ : ℝ) (w : RationalTrajectory) :=
  ∃ f, (Icc 0 a).EqOn w f ∧
    ActionLe Y f (Icc 0 1) 0 1 (freeMinimum X ℓ p + τ - initialPrice ℓ p f)

theorem PrefixSaving.minimum (h : PrefixSaving X Y ℓ p₀ a V w)
    (hy : TypicalField Y) (hℓ : 1 ≤ ℓ) :
    freeMinimum Y ℓ p₀ ≤ freeMinimum X ℓ p₀ + V := by
  obtain ⟨_,_,hh⟩ := h
  linarith only [freeMinimum_le_action hy.2 hℓ p₀ hh]

theorem PrefixSaving.near (h : PrefixSaving X Y ℓ p₀ a V w)
    (hy : TypicalField Y) (hℓ : 1 ≤ ℓ)
    (hh : freeMinimum X ℓ p₀ + V ≤ freeMinimum Y ℓ p₀ + C) :
    ∃ f, (Icc 0 a).EqOn w f ∧ FreeNear Y ℓ p₀ C f := by
  obtain ⟨f,hf,h'⟩ := h
  exact ⟨f,hf,freeNear_of_action hy.2 hℓ (h'.raise (sub_le_sub hh le_rfl))⟩

end FPP3
