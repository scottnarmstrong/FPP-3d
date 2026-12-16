module

public import FPP3.Directed.TripFrame
public import FPP3.Directed.AxisCylinder
public import FPP3.Directed.TransverseUpper
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Pulling the cylinder and tail estimates back to the original probability space
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

open IsotropicVariance.Paper.Proofs.Bridge

variable {x e : Pt 2} {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {A C δ s n : ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {W : Ω → WhiteNoiseConfig (Pt 2)}

theorem frame_preserving (hW : IsWhiteNoise W P) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) :
    MeasurePreserving (whiteAct g.symm ∘ W) P (P.map W) :=
  (white_motion_preserving (Bridge.isWhiteNoise_id_map hW) g.symm).comp
    (show MeasurePreserving W P (P.map W) from ⟨hW.1,rfl⟩)

theorem TripFrame.avoid (hg : TripFrame g x e) (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hE : ∃ E, MeasurableSet E ∧ ENNReal.ofReal d ≤ (P.map W) E ∧
      ∀ ω ∈ E, AxisGap f σ n A s d ω) :
    ∃ E, MeasurableSet E ∧ ENNReal.ofReal d ≤ P E ∧
      ∀ ω ∈ E, ∀ z : Pt 2,
        |⟪z-x,e⟫ - s*n| ≤ d*n → ‖z-x-⟪z-x,e⟫ • e‖ ≤ d*√(n*A) →
        let T := passageTime (convolutionDensity f σ (W ω))
        T x (x+n • e) + d*A < T x z + T z (x+n • e) := by
  obtain ⟨E,hm,hl,he⟩ := hE
  have hw := frame_preserving hW g
  refine ⟨_,hw.measurable hm,hl.trans_eq (hw.measure_preimage hm.nullMeasurableSet).symm,?_⟩
  intro ω hω z hz hr
  obtain ⟨w,rfl⟩ := g.surjective z
  rw [hg.axial] at hz
  rw [hg.width] at hr
  have hh := he (whiteAct g.symm (W ω)) hω w hz hr
  simp only [frame_cost hrad,hg.start,hg.finish] at hh
  exact hh

theorem TripFrame.upper (hg : TripFrame g x e) (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (ht : TubeTail (P.map W) id f σ n A δ C) :
    ∀ H : ℝ, 0 ≤ H → ∃ E, MeasurableSet E ∧
      P E ≤ ENNReal.ofReal (2*exp (-(H^2/C))) ∧
      ∀ ω ∉ E, ∀ z : Pt 2,
        let T := passageTime (convolutionDensity f σ (W ω))
        T x z + T z (x+n • e) ≤ T x (x+n • e) + δ*A →
          ‖z-x-⟪z-x,e⟫ • e‖ ≤ H*√(n*A) := by
  intro H hH
  obtain ⟨E,hm,hu,he⟩ := ht H hH
  have hw := frame_preserving hW g
  refine ⟨_,hw.measurable hm,(hw.measure_preimage hm.nullMeasurableSet).trans_le hu,?_⟩
  intro ω hω z
  obtain ⟨w,rfl⟩ := g.surjective z
  have hh := he (whiteAct g.symm (W ω)) hω w
  simp only [id_eq,frame_cost hrad,hg.start,hg.finish] at hh
  dsimp only
  rw [hg.width]
  exact hh

end FPP3
