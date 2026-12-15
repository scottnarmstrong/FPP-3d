module

public import FPP3.Braids.MatchOffset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform return of all adjusted near minimizers to the intended family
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
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}


theorem MatchBand.gap
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂) (i j : Bool) (hij : i ≠ j) :
    τ₁/2*localGauge ν r + 5*(ε*localGauge ν r) <
      arrivalGap X ℓ (familyCenter p₁ i) a (Γ j a) -
      arrivalGap X ℓ (familyCenter p₁ j) a (Γ j a) := by
  obtain ⟨hx,hℓ,hc,hw,_,hK,_,hb,_,_,ha',_⟩ := h
  obtain ⟨_,hσ,_,_,_,_,_,_,_,_,hε,he,_⟩ := hp
  obtain ⟨ha,hab,_,hbs,hu,_,_,hl,_⟩ := hb.times hc.1
  have hr := hc.1.choose
  have h₀ : (0:ℝ) < r := by exact_mod_cast hr
  have hr' := (hc.1.past hr).1
  have hW := localWidth_pos hν h₀ hr'
  have hQ := localGauge_pos hν h₀ hr'
  have hK' := mul_le_mul_of_nonneg_right he hQ.le
  have hε' := mul_pos hε hQ
  have h₁ := (hc.2 _ (familyCenter_cases p₁ i)).1
  refine lt_of_lt_of_le ?_ (hw.wrong hx hℓ hr hW ⟨ha,hab.le.trans (hbs.le.trans hu)⟩
    hl h₁ ha' (by linarith) (by linarith only [hσ]) (by linarith only [hK,hK',hε']) hij)
  linarith only [hK,hK',hε']

theorem MatchBand.returned
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂)
    (he : MatchedChange ν X Y Z₁ ℓ p₁ z r a b D₄ M H δ η ε S₀ Γ π₀)
    (hs : D*localGauge ν r ≤ S₀) :
    ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ (η*localWidth ν r) (ε*localGauge ν r)
      (τ₁/2*localGauge ν r) := by
  have hh := h.inner_range hν hp
  have hg := h.gap hν hp
  obtain ⟨hx,hℓ,hc,_,_,_,_,hb,_,_,ha',hb'⟩ := h
  obtain ⟨hL,_,h₄,hM,_,_,_,_,hτ,_,_,_,_,hH,hD,hδ,hd,_,hη,hc',hv⟩ := hp
  obtain ⟨ha,hab,hr',hbs,hu,_,_,hl,ho,_⟩ := hb.times hc.1
  have hr := hc.1.choose
  have h₀ : (0:ℝ) < r := by exact_mod_cast hr
  have h₁ := (hc.1.past hr).1
  have hW := localWidth_pos hν h₀ h₁
  have hQ := localGauge_pos hν h₀ h₁
  have hf := (hv ν hν X ℓ r t z hx.1 (zero_le_one.trans hℓ) hc.1).face_accuracy
    (x₀ := fun i => Γ i a) (y₀ := fun i => Γ (π₀ i) b) hr hW hd le_rfl hη hl.1
    (ho.2.trans (by norm_num)) ha'.1 (fun i => hb'.1 _)
  have ht := BandChange.restore he hx hν hc.1 hL hM h₄ hab hl.1 (ho.2.trans (by norm_num))
  have hs' : τ₁/2 + restoreFactor L₀ M D₄ < D := by
    have hu' : 0 ≤ matchRange L₀ D₄ := abs_nonneg _
    linarith only [hD,hτ,hu']
  have hh' : τ₁/2 + 2*restoreFactor L₀ M D₄ + matchRange L₀ D₄ ≤ H := by
    linarith only [hH,hτ]
  refine PairedChange.return_law he hx hℓ ha hab (hbs.le.trans hu) hr hr' hδ.le ht
    (mul_le_mul_of_nonneg_right hc' hQ.le) hf hh ?_ ?_ hg
  · linarith only [hs,mul_lt_mul_of_pos_right hs' hQ]
  linarith only [mul_le_mul_of_nonneg_right hh' hQ.le]

end FPP3
