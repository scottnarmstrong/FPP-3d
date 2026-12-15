module

public import FPP3.Braids.SelectedObservations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coupling exterior-selected separated spatial regions
-/

public section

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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}


theorem selected_slab_coupling (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (h₁ : ∀ i, IsClosed (E i)) (h₂ : ∀ i, IsClosed (J i)) (hδ : 0 < δ)
    (hd : ∀ i, ∀ x ∈ E i, ∀ y ∈ J i, 3*δ < dist x y)
    (hi : Measurable[hatExteriorInfo N j] ι₀) :
    ∃ Q : Measure FieldTriple, LocalPair ν N j Q ∧
      ∀ᵐ z ∂Q, SameLocalHat N j (E (ι₀ z.1)) z.1 z.2.1 ∧
        SameLocalHat N j (J (ι₀ z.1)) z.1 z.2.2 := by
  obtain ⟨f,hf,he⟩ := Measurable.exists_eq_measurable_comp
    (f:=hatExterior N j) hi
  let k := f ∘ hatExterior N j
  let l := k ∘ (@Prod.fst RationalField RationalField)
  let A (i : ℕ) := jointPanel N j (E i) (J i)
  let B (i : ℕ) := splitPanel N j (E i) (J i)
  have hk : Measurable k := hf.comp (hatExterior_measurable N j)
  have hl : Measurable l := hk.comp measurable_fst
  have ha (i : ℕ) : Measurable (A i) := jointPanel_measurable hN hj (h₁ i) (h₂ i)
  have hb (i : ℕ) : Measurable (B i) := splitPanel_measurable hN hj (h₁ i) (h₂ i)
  have hs : Measurable (fun z : HatPanel => f z.1) := hf.comp measurable_fst
  have hm := selected_law hk hl ha hb hs (fun _ _ => rfl) (fun _ _ => rfl)
    (fun i => slab_product hν hN hj (h₁ i) (h₂ i) hδ (hd i))
  obtain ⟨Q,hq,hr,hu⟩ := projected_coupling (measurable_selected_panel hk ha)
    (measurable_selected_panel hl hb) hm
  have hh : LocalPair ν N j Q := ⟨hq,hr⟩
  refine ⟨Q,hh,?_⟩
  filter_upwards [hu,hh.agreement] with z hz ht
  have h₀ : hatExterior N j z.1 = hatExterior N j z.2.1 := congrArg Prod.fst hz
  have hkl : l z.2 = k z.1 := congrArg f h₀.symm
  rw [hkl] at hz
  rw [he]
  exact ⟨⟨h₀,congrArg Prod.fst (congrArg Prod.snd hz)⟩,
    ⟨h₀.trans ht,congrArg Prod.snd (congrArg Prod.snd hz)⟩⟩

end FPP3
