module

public import FPP3.Braids.RunSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic decomposition into ordinary portions and charged runs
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
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}


theorem RepairedTrace.split (h : RepairedTrace r W R (2*k) a₀ z₀ F)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hy : RationalComposes (F (2*k))) (hb : RunBound (F (2*k)) Φ J a₀ z₀ r W k A₀ D)
    (hg : RunGaps (F 0) (F (2*k)) Φ J a₀ z₀ r W k A₀ (K+D)) (hK : 0 ≤ K)
    (hn : n ≤ 2*k) (ha : a ≤ b) (hw : ActionLe (F n) w (Icc a b) a b C) :
    RunSplit (F 0) (F (2*k)) Φ J a₀ z₀ r W A₀ K n a b w C := by
  induction n generalizing b C with
  | zero => exact Or.inl hw
  | succ n ih =>
    have hn' := Nat.le_of_succ_le hn
    rcases (h n hn).2.1.symm.split ha hw with ht|⟨d,e,D,hs⟩
    · exact (ih hn' ha ht).weaken
    obtain ⟨hm,hd,he,D₁,D₂,h₁,h₂,hh⟩ := hs
    obtain ⟨hs,ht,hv⟩ := h.segment hl hu hn hm
    have hh' := h.tail hn' (fun l hj => (hl.2.1 l n hj hn).trans ht.1.1) he h₂
    exact (ih hn' hd h₁).extend hy hb hg hK hn hd hm.2.1 he hs ht hv hh' hh

theorem AdjustedGuide.runBound (h : AdjustedGuide X Y Φ J τ₀ a₀ z₀ k r W Q R B₁ ω)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (hx : RegularField X) (hω : ∀ p, |ω p| ≤ D)
    (hc : BandPrice X (τ₀ 0) (τ₀ k) E r P₀ Q) :
    RunBound Y Φ J a₀ z₀ r W k (slotPrice B₁ Q) (D+5*B₁ false*Q) := by
  intro i j hij hj he s t hst x y hs ht C hw
  have hh := h.2.2.1.run hl hu hb hx hc h.1.1 h.2.1 (hij.trans_lt hj) hj he hs ht hst hw
  have ht' := guideTarget_lower (B₁:=B₁) (Q:=Q) hij hj (hω (guideColor i))
  linarith only [hh,ht']

theorem AdjustedGuide.split (h : AdjustedGuide X Y Φ J τ₀ a₀ z₀ k r W Q R B₁ ω)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : RunBound Y Φ J a₀ z₀ r W k A₀ D)
    (hg : RunGaps X Y Φ J a₀ z₀ r W k A₀ (K+D)) (hK : 0 ≤ K)
    (ha : a ≤ b) (hw : ActionLe Y w (Icc a b) a b C) :
    RunSplit X Y Φ J a₀ z₀ r W A₀ K (2*k) a b w C := by
  obtain ⟨hy,_,_,F,rfl,rfl,hf⟩ := h
  exact hf.split hl hu hy.1 hb hg hK le_rfl ha hw

end FPP3
