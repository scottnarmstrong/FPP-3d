module

public import FPP3.Prism.PairLaw
public import FPP3.Prism.MotionCosts

/-!
# The cost of joining two rotated path pieces

The original and rotated pieces each stay on the appropriate side of
one plane, including their unit neighborhoods. Thus their joint cost
arrays have the same law. The joining segment is charged at the
deterministic upper bound for the density.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open scoped Distributions

namespace FPP3

def MotionPiece (τ t : ℝ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (γ : RectifiableCurve (Pt 2)) : Prop :=
  WithinNoise (planePast τ (τ * t)) γ ∧
  WithinNoise (planePast τ (τ * t)) (movedCurve g γ)

noncomputable def motionBridge (b : ℝ) (g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2)
    (γ η : RectifiableCurve (Pt 2)) : ℝ :=
  b * dist (g (γ.toFun 1)) (h (η.toFun 0))

variable {ι : Type*} [Countable ι] {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U V : ι → RectifiableCurve (Pt 2)} {τ t b T : ℝ} {x y : Pt 2}
  {g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {E : Set (WhiteNoiseConfig (Pt 2))}

omit [Countable ι] in
theorem motionPiece_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (hU : ∀ i, MotionPiece τ t g (U i)) :
    Measurable[crossingInfo τ t 0] (pathCosts f σ U) ∧
    Measurable[crossingInfo τ t 0] (pathCosts f σ (movedCurve g ∘ U)) := by
  rw [crossingInfo, add_zero]
  exact ⟨pathCosts_regional hs hc fun i => (hU i).1, pathCosts_regional hs hc fun i => (hU i).2⟩

theorem motion_tail (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hc : Continuous σ) (hb : ∀ z, σ z ≤ b) (hb' : 0 ≤ b)
    (hU : ∀ i, MotionPiece 1 t g (U i)) (hV : ∀ i, MotionPiece (-1) t h (V i))
    (h0 : ∀ i, g ((U i).toFun 0) = x) (h1 : ∀ i, h ((V i).toFun 1) = y)
    (hE : ∀ ν ∈ E, ∃ i, pathCosts f σ U ν i + motionBridge b g h (U i) (V i) +
      pathCosts f σ V ν i ≤ T) :
    μ.real E ≤ μ.real {ν | passageTime (convolutionDensity f σ ν) x y ≤ T} := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨hL, hL'⟩ := motionPiece_measurable hs hc hU
  obtain ⟨hR, hR'⟩ := motionPiece_measurable hs hc hV
  have hh := independent_join_probability (crossingInfo_le 1 t 0) (crossingInfo_le (-1) t 0)
    (plane_halves_indep hμ t) hL hR hL' hR' (pathCosts_law hμ hrad hs hc g U)
    (pathCosts_law hμ hrad hs hc h V) (fun i => motionBridge b g h (U i) (V i)) T
  refine (measureReal_mono (fun ν hν => hE ν hν)).trans (hh.le.trans (measureReal_mono ?_))
  rintro ν ⟨i, hi⟩
  have hm : Measurable (convolutionDensity f σ ν) :=
    (hc.comp (Infra.Example.continuous_convolution f hs ν)).measurable
  exact (passageTime_join hm (fun _ => hb _) hb' (movedCurve g (U i)) (movedCurve h (V i))
    (h0 i) (h1 i)).trans hi

end FPP3
