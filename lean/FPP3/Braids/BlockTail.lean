module

public import FPP3.Braids.AnchorBlock
public import FPP3.Braids.BandPartition
public import FPP3.Braids.MeshCount
public import FPP3.Braids.AdjustmentRank
public import FPP3.Braids.SafetyGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling all the anchor blocks at once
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


noncomputable def guideBudget (K C T : ℝ) : ℝ :=
  1+20*(K * |enlargedBudget (1/10) C (20*T) (guideRank T) 0|)

theorem guideBudget_one (hK : 0 ≤ K) (C T : ℝ) : 1 ≤ guideBudget K C T :=
  le_add_of_nonneg_right (by positivity)

theorem guideBudget_power (hK : 0 ≤ K) (hC : 0 ≤ C) :
    PowerBound (guideBudget K C) := by
  have he := powerBound_const (by norm_num : (0:ℝ) ≤ 20)
  have hh := (he.mul powerBound_id).enlarged guideRank_power
    (by norm_num : (0:ℝ) < 1/10) hC
  exact (powerBound_const zero_le_one).add (he.mul ((powerBound_const hK).mul hh.abs))

theorem GuideSchedule.price_tail (h : GuideSchedule a b r k)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/10) 1 K)
    (hK : 0 ≤ K) (hT : 0 ≤ T) (hk : 2*k ≤ guideCap T) (hb : b-a ≤ 1)
    (hR : R ≤ (2:ℝ)^(guideRank T) * √((r:ℝ)*gaugeEnvelope ν (1/10) r))
    (hf : ∀ (u : ℚ) (hu : 0 < u), (u:ℝ) ≤ 1 → ∀ o z, ∀ v : ℝ, 0 ≤ v →
      (ν : Measure RationalField).real {X | ¬ BoxInterpolation ν (1/10) hu o z C v X} ≤
        5000*exp (-v)) (z : BraidSpace) :
    (ν : Measure RationalField).real {X |
      ¬ BandPrice X a b (closedBall z R) r (guideBudget K C T) (gaugeEnvelope ν (1/10) r)}
      ≤ (guideCap T:ℝ)^2 * (5000*exp (-(20*T))) := by
  let τ : Fin (k+1) → ℚ := fun i => uniformTimes a b k i.val
  let A : Fin (k+1) × Fin (k+1) → Set RationalField := fun ij =>
    {X | ij.1 < ij.2 ∧ ¬ BandUniform X (τ ij.1) (τ ij.2) (closedBall z R)
      (stepSpan r (τ ij.1) (τ ij.2) * (K * |enlargedBudget (1/10) C (20*T)
        (guideRank T) 0|) * gaugeEnvelope ν (1/10) r)}
  have ha : ∀ ij, (ν : Measure RationalField).real (A ij) ≤ 5000*exp (-(20*T)) := by
    rintro ⟨i,j⟩
    by_cases hij : i < j
    · obtain ⟨hl,hu⟩ := h.range hij
      have hd : 0 < τ j - τ i := h.2.1.trans_le hl
      have he : ((τ j - τ i:ℚ):ℝ) ≤ 1 := by exact_mod_cast hu.trans hb
      refine (measureReal_mono ?_).trans (hf _ hd he (τ i) z (20*T) (by positivity))
      exact fun _ hx hh => hx.2 (BoxInterpolation.anchor hh hν hg h.2.1 hl he (by ring) hR)
    have h₀ : A (i,j) = ∅ := by ext; simp [A,hij]
    rw [h₀,measureReal_empty]
    positivity
  have hc : (Fintype.card (Fin (k+1) × Fin (k+1)) : ℝ) ≤ (guideCap T:ℝ)^2 := by
    rw [Fintype.card_prod,Fintype.card_fin,← sq]
    have h₁ := h.2.2.1
    exact_mod_cast pow_le_pow_left₀ (Nat.zero_le _) (show k+1 ≤ guideCap T by omega) 2
  refine (finite_failure_union ?_ ha).trans
    (mul_le_mul_of_nonneg_right hc (by positivity))
  intro X hx
  by_contra hh
  apply hx
  intro s t hs hst ht x hx y hy
  obtain ⟨i,j,hij,his,htj,he⟩ := h.enclose hs hst ht
  have hh' : X ∉ A (i,j) := fun h' => hh (mem_iUnion.mpr ⟨(i,j),h'⟩)
  have hl := (h.range hij).1
  have hu := (h.range hij).2.trans hb
  have hp := gaugeEnvelope_pos hν (show (1:ℝ)/10 ≤ 1/3 by norm_num)
    (by exact_mod_cast h.2.1 : (0:ℝ) < r) (by exact_mod_cast hl.trans hu)
  exact anchor_price (of_not_not fun h' => hh' ⟨hij,h'⟩) h.2.1 his hst htj
    (by positivity) hp.le he hx hy

end FPP3
