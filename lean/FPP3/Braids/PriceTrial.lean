module

public import FPP3.Braids.InteriorObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact families of priced path trials
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}
variable {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}


abbrev PriceTrial := RationalTrajectory × ℝ

def priceBox (a b : ℚ) (B : ℝ) (n : ℕ) : Set PriceTrial :=
  pathWindow (Icc a b) (closedBall 0 B) n n ×ˢ Icc (-(n:ℝ)) n

theorem priceBox_compact (a b : ℚ) (B : ℝ) (n : ℕ) : IsCompact (priceBox a b B n) :=
  (pathWindow_compact isClosed_closedBall _ _ _).prod isCompact_Icc

theorem priceBox_mono (a b : ℚ) (hB : B ≤ D) (hn : m ≤ n) :
    priceBox a b B m ⊆ priceBox a b D n := by
  rintro ⟨w,c⟩ ⟨hw,hc⟩
  have hn' : (m:ℝ) ≤ n := by exact_mod_cast hn
  have he := pathWindow_mono hn' hn' hw
  exact ⟨⟨he.1,fun i hi => closedBall_subset_closedBall hB (he.2.1 i hi),he.2.2⟩,
    Icc_subset_Icc (neg_le_neg hn') hn' hc⟩

theorem priceBox_position {z : PriceTrial} (h : z ∈ priceBox a b B n) :
    TracksIn a b B z.1 := by
  intro l hl
  simpa only [mem_closedBall,dist_zero_right] using h.1.2.1 l hl

theorem priceBox_exists (h : RegularTrack a b w) (hB : TracksIn a b B w) (c : ℝ) :
    ∃ n : ℕ, (w,c) ∈ priceBox a b B n := by
  obtain ⟨m,hm⟩ := h.window
  obtain ⟨n,hn⟩ := exists_nat_ge (max (m:ℝ) |c|)
  obtain ⟨hl,hu⟩ := max_le_iff.mp hn
  have he := pathWindow_mono hl hl hm
  refine ⟨n,⟨he.1,?_,he.2.2⟩,abs_le.mp hu⟩
  intro l hh
  simpa only [mem_closedBall,dist_zero_right] using hB l hh

def pricedTrial (a b : ℚ) (X : RationalField) (g : BraidSlice)
    (r : ℝ) (z : PriceTrial) : Prop :=
  ActionLe X z.1 (Icc a b) a b z.2 ∧ z.2 + g (z.1 a,z.1 b) ≤ r

theorem pricedTrial_continuous {f : U → PriceTrial} (hf : Continuous f) (a b : ℚ) :
    Continuous (fun z : BraidSlice × U =>
      (f z.2).2 + z.1 ((f z.2).1 a,(f z.2).1 b)) :=
  (hf.snd.comp continuous_snd).add (continuous_fst.eval
    ((((continuous_apply a).comp hf.fst).comp continuous_snd).prodMk
      (((continuous_apply b).comp hf.fst).comp continuous_snd)))

theorem CompactObservation.priced [SecondCountableTopology U] [RegularSpace U]
    {f : U → PriceTrial} (hf : Continuous f) (hab : a < b) (hB : B ≤ D)
    (hw : f '' L ⊆ priceBox a b B n)
    (h₁ : ∀ A : Set RationalField, MeasurableSet[interiorInfo a b (closedBall 0 D)] A →
      MeasurableSet (Z₁ ⁻¹' A)) (h₂ : Measurable Z₂) (r : ℝ) :
    CompactObservation L (fun ω z => pricedTrial a b (Z₁ ω) (Z₂ ω) r (f z)) := by
  have he : (fun z => (f z).1) '' L ⊆ pathWindow (Icc a b) (closedBall 0 D) n n := by
    rintro _ ⟨z,hz,rfl⟩
    exact (priceBox_mono a b hB le_rfl (hw (mem_image_of_mem f hz))).1
  refine (CompactObservation.action hf.fst hf.snd hab le_rfl le_rfl
    (Nat.cast_nonneg _) he h₁).and ?_
  exact CompactObservation.closed
    (T := fun g z => (f z).2 + g ((f z).1 a,(f z).1 b) ≤ r)
    (isClosed_le (pricedTrial_continuous hf a b) continuous_const) h₂ _

end FPP3
