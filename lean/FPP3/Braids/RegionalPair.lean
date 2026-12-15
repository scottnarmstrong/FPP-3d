module

public import FPP3.Braids.RegionalProxy
public import FPP3.Braids.WhiteHarris
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Monotone comparisons for regional passage events
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d : ℝ}
variable {S : Set (Pt 2)} {ω ω' : WhiteNoiseConfig (Pt 2)}
    {ρ ρ' : Pt 2 → ℝ} {x y : Pt 2}

def DensityOrder (S : Set (Pt 2)) (ρ ρ' : Pt 2 → ℝ) : Prop :=
  ∀ x, closedBall x 1 ⊆ S → ρ x ≤ ρ' x

theorem DensityOrder.mono {S' : Set (Pt 2)} (h : DensityOrder S ρ ρ') (hs : S' ⊆ S) :
    DensityOrder S' ρ ρ' :=
  fun x hx => h x (hx.trans hs)

theorem regional_observations (hf₀ : ∀ x, 0 ≤ f x) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (S : Set (Pt 2)) :
    ∃ F : ℕ → 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ i z, 0 ≤ F i z) ∧ (∀ i, tsupport ⇑(F i) ⊆ S) ∧
      ∀ ω ω' : WhiteNoiseConfig (Pt 2), (∀ i, d * ω (F i) ≤ d * ω' (F i)) →
        DensityOrder S (convolutionDensity f σ ω) (convolutionDensity f σ ω') := by
  let T := {x : Pt 2 | closedBall x 1 ⊆ S}
  by_cases h : T.Nonempty
  · let : Nonempty T := h.to_subtype
    let F := fun i => IsotropicVariance.TestFunction.reflectTranslate f (denseSeq T i).val
    refine ⟨F,fun _ _ => hf₀ _,fun i =>
      (Infra.Example.tsupport_reflectTranslate_subset f hf _).trans (denseSeq T i).property,?_⟩
    intro ω ω' he x hx
    have hc (ν : WhiteNoiseConfig (Pt 2)) :
        Continuous (fun p : T => convolutionDensity f σ ν p.val) :=
      (hσ.comp (Infra.Example.continuous_convolution f hf ν)).comp continuous_subtype_val
    exact (denseRange_denseSeq T).induction_on
      (p := fun p : T => convolutionDensity f σ ω p.val ≤ convolutionDensity f σ ω' p.val)
      (⟨x,hx⟩ : T)
      (isClosed_le (hc ω) (hc ω')) (fun i => hm _ _ (he i))
  · refine ⟨fun _ => 0,by simp,by simp,?_⟩
    exact fun _ _ _ x hx => (h ⟨x,hx⟩).elim

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d : ℝ}
variable {S : Set (Pt 2)} {ω ω' : WhiteNoiseConfig (Pt 2)}
    {ρ ρ' : Pt 2 → ℝ} {x y : Pt 2}
variable {J : Type*} {A B : J → Set (WhiteNoiseConfig (Pt 2))}
    {U V : J → Set (Pt 2)}

def DecreasingEvent (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (S : Set (Pt 2)) (A : Set (WhiteNoiseConfig (Pt 2))) : Prop :=
  ∀ ω ω', DensityOrder S (convolutionDensity f σ ω) (convolutionDensity f σ ω') → ω' ∈ A → ω ∈ A

theorem DecreasingEvent.enlarge {S' : Set (Pt 2)}
    {A : Set (WhiteNoiseConfig (Pt 2))} (ha : DecreasingEvent f σ S A) (hs : S ⊆ S') :
    DecreasingEvent f σ S' A :=
  fun _ _ he => ha _ _ (he.mono hs)

theorem regional_pair [Countable J] (hμ : IsWhiteNoise id μ)
    (hf₀ : ∀ x, 0 ≤ f x) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j))
    (ha : ∀ j, DecreasingEvent f σ (U j) (A j))
    (hb : ∀ j, DecreasingEvent f σ (V j) (B j))
    (hd : ∀ j, Disjoint (U j) (V j)) :
    μ.real (commonEvent A B) ≤ (μ.prod μ).real (pairedEvent A B) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  choose F hf' hs he using fun j => regional_observations hf₀ hf hσ hm (U j)
  choose G hg' ht he' using fun j => regional_observations hf₀ hf hσ hm (V j)
  refine white_pair hμ d hf' hg' ?_ hA hB ?_ ?_
  · intro j i i' z hz
    by_contra hn
    exact disjoint_left.mp (hd j) (hs j i (subset_tsupport _ hz)) (ht j i' (subset_tsupport _ hn))
  · exact fun j ω ω' hw => ha j ω ω' (he j ω ω' hw)
  · exact fun j ω ω' hw => hb j ω ω' (he' j ω ω' hw)

theorem regional_harris (hμ : IsWhiteNoise id μ)
    (hf₀ : ∀ x, 0 ≤ f x) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    {A B : Set (WhiteNoiseConfig (Pt 2))} (hA : MeasurableSet A) (hB : MeasurableSet B)
    (ha : DecreasingEvent f σ univ A) (hb : DecreasingEvent f σ univ B) :
    μ.real A * μ.real B ≤ μ.real (A ∩ B) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  obtain ⟨F,hF,_,he⟩ := regional_observations hf₀ hf hσ hm univ
  exact white_harris hμ d hF hF hA hB
    (fun ω ω' hw => ha ω ω' (he ω ω' hw)) (fun ω ω' hw => hb ω ω' (he ω ω' hw))

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric IsotropicVariance
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped ENNReal Topology Function Distributions

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d : ℝ}
variable {S : Set (Pt 2)} {ω ω' : WhiteNoiseConfig (Pt 2)}
    {ρ ρ' : Pt 2 → ℝ} {x y : Pt 2}

theorem DensityOrder.pathCost_le (h : DensityOrder S ρ ρ')
    (hb : ∀ z, ρ' z ≤ b) {γ : RectifiableCurve (Pt 2)} (hγ : WithinNoise S γ) :
    pathCost ρ γ ≤ pathCost ρ' γ := by
  refine ENNReal.toReal_mono (pathCost_finite hb γ) (lintegral_mono_ae ?_)
  filter_upwards [γ.ae_mem_Icc] with t ht
  exact ENNReal.ofReal_le_ofReal (h _ (hγ t ht))

theorem DensityOrder.library_le (h : DensityOrder S ρ ρ')
    (hb : ∀ z, ρ' z ≤ b) {Γ : ℕ × ℕ → RectifiableCurve (Pt 2)}
    (hn : Nonempty {j // WithinNoise S (Γ j)}) :
    regionalLibraryPrice S Γ ρ ≤ regionalLibraryPrice S Γ ρ' := by
  apply le_ciInf
  intro j
  exact (regionalLibraryPrice_le Γ j.property ρ).trans (h.pathCost_le hb j.property)

theorem monotone_proxy (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (S : Set (Pt 2)) (x y : Pt 2) :
    ∃ T : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] T ∧
      (∀ ω ω', DensityOrder S (convolutionDensity f σ ω) (convolutionDensity f σ ω') → T ω ≤ T ω') ∧
      (∀ ω, passageTime (convolutionDensity f σ ω) x y ≤ T ω) ∧
      ∀ ω, PriceClearance S (convolutionDensity f σ ω) x y →
        T ω = passageTime (convolutionDensity f σ ω) x y := by
  obtain ⟨Γ,hΓ,hL⟩ := configuration_path_library hf hσ ha hb x y
  have hm (ω) : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hu (ω z) : convolutionDensity f σ ω z ≤ b := (hb _).2
  by_cases hn : Nonempty {j // WithinNoise S (Γ j)}
  · refine ⟨_,regionalLibraryPrice_measurable hf hσ S Γ,
      fun ω ω' h => h.library_le (hu ω') hn,?_,?_⟩
    · exact fun ω => le_ciInf (fun j => passage_le_pathCost (hu ω)
        (Γ j.val) (hΓ j.val).1 (hΓ j.val).2)
    · exact fun ω h => regionalLibraryPrice_eq Γ (hm ω) (hu ω) hΓ (hL ω) h
  · have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
    refine ⟨fun _ => b * dist x y,measurable_const,fun _ _ _ => le_rfl,
      fun ω => Proofs.Profiles.passageTime_le_mul_dist (hu ω) hb' _ _,?_⟩
    intro ω h
    obtain ⟨l,hl⟩ := hL ω 0
    refine (hn ⟨⟨(0,l),?_⟩⟩).elim
    intro t ht
    apply h
    simpa using nearCurve_split (hm ω) (hu ω) (by positivity)
      (hΓ _).1 (hΓ _).2 hl ht

end FPP3
