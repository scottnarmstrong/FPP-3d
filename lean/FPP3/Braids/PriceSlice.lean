module

public import FPP3.Braids.SpreadMass
public import FPP3.Braids.ExteriorProfiles
public import FPP3.Braids.BandInfo
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reconstructing continuous endpoint prices from exterior observations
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
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}


noncomputable def densePrices (g : BraidSlice) (n : ℕ) := g (denseSeq BraidPair n)

theorem densePrices_injective : Function.Injective densePrices := by
  intro g h he
  ext x
  exact (denseRange_denseSeq BraidPair).induction_on x (isClosed_eq g.continuous h.continuous)
    (fun n => congrFun he n)

theorem densePrices_embedding : MeasurableEmbedding densePrices := by
  let : IsCompletelyMetrizableSpace BraidSlice :=
    IsCompletelyMetrizableSpace.of_completeSpace_metrizable
  let : PolishSpace BraidSlice := PolishSpace.mk
  refine Continuous.measurableEmbedding ?_ densePrices_injective
  exact continuous_pi fun n => continuous_eval_const _

noncomputable def priceSlice (ℓ : ℝ) (p : BraidSpace) (a b : ℚ) (z : BraidSpace)
    (W Q : ℝ) (X : RationalField) : BraidSlice :=
  densePrices_embedding.invFun (fun n =>
    let x := denseSeq BraidPair n
    (arrivalPrice X ℓ p a (worldPoint W z x.1) +
      departurePrice X b (worldPoint W z x.2)) / Q)

theorem priceSlice_eq (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (p z : BraidSpace) (a b : ℚ) (W Q : ℝ) (v : BraidPair) :
    priceSlice ℓ p a b z W Q X v =
    (arrivalPrice X ℓ p a (worldPoint W z v.1) +
      departurePrice X b (worldPoint W z v.2)) / Q := by
  have hw : Continuous (worldPoint W z) := by
    unfold worldPoint
    fun_prop
  let G : BraidSlice := ⟨fun v => (arrivalPrice X ℓ p a (worldPoint W z v.1) +
    departurePrice X b (worldPoint W z v.2)) / Q,
    (((arrivalPrice_continuous hX hℓ p a).comp (hw.comp continuous_fst)).add
      ((departurePrice_continuous hX b).comp (hw.comp continuous_snd))).div_const _⟩
  exact congrArg (fun g : BraidSlice => g v)
    (densePrices_embedding.leftInverse_invFun G)

theorem priceSlice_exterior (ℓ : ℝ) (p z : BraidSpace) (a b : ℚ) (W Q : ℝ)
    (E : Set BraidSpace) :
    @Measurable _ _ (exteriorInfo a b E) _ (priceSlice ℓ p a b z W Q) := by
  have he : restInfo a b ≤ exteriorInfo a b E := le_sup_left
  refine Measurable.mono ?_ he le_rfl
  have hl := restInfo_restriction (s:=a) (t:=b) (u:=0) (v:=(a:ℝ))
    (disjoint_left.mpr fun _ h h' => h'.2.not_ge h.1.le)
  have hr := restInfo_restriction (s:=a) (t:=b) (u:=(b:ℝ)) (v:=1)
    (disjoint_left.mpr fun _ h h' => h.2.not_ge h'.1.le)
  have ha (x : BraidSpace) : Measurable[restInfo a b] (fun X => arrivalPrice X ℓ p a x) :=
    exterior_evaluation (mΩ:=restInfo a b) x (arrivalPrice_measurable ℓ p a) hl
      (fun X => (arrivalPrice_restrict _ _ _ _ _).symm)
  have hb (x : BraidSpace) : Measurable[restInfo a b] (fun X => departurePrice X b x) :=
    exterior_evaluation (mΩ:=restInfo a b) x (departurePrice_measurable b) hr
      (fun X => (departurePrice_restrict _ _ _).symm)
  let : MeasurableSpace RationalField := restInfo a b
  unfold priceSlice
  exact densePrices_embedding.measurable_invFun.comp
    (Measurable.of_eval fun n =>
      ((ha (worldPoint W z (denseSeq BraidPair n).1)).add
        (hb (worldPoint W z (denseSeq BraidPair n).2))).div_const Q)

end FPP3
