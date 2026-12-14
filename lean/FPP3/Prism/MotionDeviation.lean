module

public import FPP3.Prism.MotionSaving
public import FPP3.Prism.TailWindow
import Mathlib.Tactic.Linarith

/-!
# An event permitting a shortcut forces a passage-time deviation

Choose one pair of cuts per eligible path index. The saving is required
for every density between the ellipticity bounds, so this choice is
deterministic. The index set can be empty.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open scoped Distributions

namespace FPP3

def MotionShortcut (a b t D : ℝ) (g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2)
    (γ : RectifiableCurve (Pt 2)) : Prop :=
  ∃ U V : RectifiableCurve (Pt 2), MotionPiece 1 t g U ∧ MotionPiece (-1) t h V ∧
    g (U.toFun 0) = γ.toFun 0 ∧ h (V.toFun 1) = γ.toFun 1 ∧
    ∀ ρ : Pt 2 → ℝ, Measurable ρ → (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
      pathCost ρ U + motionBridge b g h U V + pathCost ρ V + 3 * D ≤ pathCost ρ γ

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b t D ε p : ℝ} {x y : Pt 2}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {s : WhiteNoiseConfig (Pt 2) → ℕ}
  {g h : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {E : Set (WhiteNoiseConfig (Pt 2))}

theorem motion_deviation (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hc : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hxy : ∀ j, (Γ j).toFun 0 = x ∧ (Γ j).toFun 1 = y)
    (hnear : ∀ ν, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν)))
    (hE : ∀ ν ∈ E, MotionShortcut a b t D g h (Γ (s ν)))
    (hε : 0 ≤ ε) (he : ε ≤ D) (hD : 0 < D)
    (hvar : variance (fun ν => passageTime (convolutionDensity f σ ν) x y) μ ≤ p ^ 2 * D ^ 2) :
    μ.real E ≤ 2 * p ^ 2 := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let T := fun ν => passageTime (convolutionDensity f σ ν) x y
  let F := {ν | T ν ≤ μ[T] + D}
  let I := s '' E
  have hI (i : I) : MotionShortcut a b t D g h (Γ i.val) := by
    obtain ⟨ν, hν, heq⟩ := i.property
    rw [← heq]
    exact hE ν hν
  unfold MotionShortcut at hI
  choose U V hU hV h0 h1 hsave using hI
  have hT : MemLp T 2 μ := passage_memLp hμ hs hc
    (fun z => ⟨ha.le.trans (hb z).1, (hb z).2⟩) x y 2
  obtain ⟨hlo, hhi⟩ := variance_window hT hD hvar
  have hl : μ.real (E ∩ F) ≤ p ^ 2 := by
    refine le_trans (motion_tail hμ hrad hs hc (fun z => (hb z).2)
      (ha.le.trans ((hb 0).1.trans (hb 0).2)) hU hV
      (fun i => (h0 i).trans (hxy _).1) (fun i => (h1 i).trans (hxy _).2) ?_) hlo
    intro ν hν
    let i : I := ⟨s ν, ν, hν.1, rfl⟩
    refine ⟨i, ?_⟩
    have hm : Measurable (convolutionDensity f σ ν) :=
      (hc.comp (Infra.Example.continuous_convolution f hs ν)).measurable
    have h₁ := hsave i _ hm (fun _ => hb _)
    have h₂ : pathCost (convolutionDensity f σ ν) (Γ i.val) ≤ T ν + ε :=
      (pathCost_near_iff (fun _ => (hb _).2) hε _ (hxy _).1 (hxy _).2).mp (hnear ν)
    have h₃ : T ν ≤ μ[T] + D := hν.2
    unfold pathCosts
    linarith only [h₁, h₂, h₃, he]
  have hsub : E ⊆ (E ∩ F) ∪ Fᶜ := fun ν hν =>
    (Classical.em (ν ∈ F)).imp (fun hf => ⟨hν, hf⟩) id
  rw [two_mul]
  exact (measureReal_mono hsub).trans ((measureReal_union_le _ _).trans (add_le_add hl hhi))

end FPP3
