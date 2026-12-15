module

public import FPP3.Braids.PairedOffer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price gap for entering the other family's tube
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}


theorem SpacedPair.dist_of_ne (h : SpacedPair z R σ x₀) (hij : i' ≠ j') :
    σ ≤ dist (x₀ i') (x₀ j') := by
  cases i' <;> cases j'
  · contradiction
  · rw [dist_comm]; exact h.2
  · exact h.2
  contradiction

theorem siteVisit_face (hw : FreeNear X ℓ p₁ (τ*localGauge ν r) w)
    (hr : 0 < r) (hW : 0 < localWidth ν r) (ha : a ∈ Icc (0:ℚ) 1)
    (hl : localTime r t a ∈ Icc (-2:ℚ) 0)
    (hx : dist (w a) z ≤ H*localWidth ν r) :
    SiteVisit ν X ℓ p₁ r t z H τ w := by
  refine ⟨hw,localTime r t a,hl,?_,?_⟩
  · rwa [worldTime_local hr]
  rwa [localTrack_at hr,localPoint_norm hW,div_le_iff₀ hW]

theorem VisitsStable.face (h : VisitsStable ν X ℓ p₁ r t z H τ δ)
    (hw : SiteVisit ν X ℓ p₁ r t z H τ w) (hw' : SiteVisit ν X ℓ p₁ r t z H τ w')
    (hr : 0 < r) (hW : 0 < localWidth ν r) (hl : localTime r t a ∈ Icc (-2:ℚ) 0) :
    dist (w a) (w' a) < δ*localWidth ν r := by
  rw [← localTrack_pair_dist hr hW t z w w' a a,mul_comm δ]
  exact mul_lt_mul_of_pos_left ((h w w' hw hw').1 _ hl) hW

theorem WitnessPair.wrong (h : WitnessPair X ℓ p₁ t z D K Γ)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hr : 0 < r) (hW : 0 < localWidth ν r)
    (ha : a ∈ Icc (0:ℚ) 1) (hl : localTime r t a ∈ Icc (-2:ℚ) 0)
    (hs : VisitsStable ν X ℓ (familyCenter p₁ i') r t z H τ δ)
    (hp : SpacedPair z (R*localWidth ν r) (σ*localWidth ν r) (fun i => Γ i a))
    (hR : R ≤ H) (hδ : δ ≤ σ) (hK : K ≤ τ*localGauge ν r) (hij : i' ≠ j') :
    τ*localGauge ν r-K ≤ arrivalGap X ℓ (familyCenter p₁ i') a (Γ j' a) -
      arrivalGap X ℓ (familyCenter p₁ j') a (Γ j' a) := by
  have he (i : Bool) : dist (Γ i a) z ≤ H*localWidth ν r :=
    (hp.1 i).trans (mul_le_mul_of_nonneg_right hR hW.le)
  by_contra! hh
  have h₀ := (h.1 j').1.arrivalGap hx hℓ ha
  obtain ⟨w,hw,hf⟩ := arrivalGap_near (x := Γ j' a) (K := τ*localGauge ν r)
    (p₁ := familyCenter p₁ i') hx hℓ ha (by linarith only [h₀,hh])
  have hv := siteVisit_face ((h.1 i').1.mono hK) hr hW ha hl (he i')
  have hv' := siteVisit_face hf hr hW ha hl (by rw [hw]; exact he j')
  have ht := hs.face hv hv' hr hW hl
  rw [hw] at ht
  exact ht.not_ge ((mul_le_mul_of_nonneg_right hδ hW.le).trans (hp.dist_of_ne hij))

end FPP3
