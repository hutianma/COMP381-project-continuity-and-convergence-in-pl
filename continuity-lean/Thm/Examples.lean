import Thm.Continuous

/-!
# Continuity examples

Explicit epsilon-delta proofs, library reuse,
and automated proof construction.
-/

namespace ContinuityProject

-- 1. Explicit epsilon-delta proof.
theorem identity_continuous_explicit :
    Continuous (fun x : ℝ => x) := by
  rw [Metric.continuous_iff]
  intro a ε hε
  exact ⟨ε, hε, fun x hx => hx⟩

-- 2. Reuse an existing library theorem.
theorem identity_continuous_library :
    Continuous (fun x : ℝ => x) := by
  exact continuous_id

--------------------------------------------
theorem polynomial_continuous_auto :
    Continuous (fun x : ℝ => x ^ 2 + 1) := by
  continuity

theorem steep_linear_continuous :
    Continuous (fun x : ℝ => (10 : ℝ) ^ 9 * x) := by
  continuity

noncomputable def stepAt (c x : ℝ) : ℝ :=
  if x < c then 0 else 1

theorem stepAt_not_continuousAt (c : ℝ) :
    ¬ ContinuousAt (stepAt c) c := by
  intro h
  rw [Metric.continuousAt_iff] at h

  obtain ⟨δ, hδ, hbound⟩ :=
    h (1 / 2) (by norm_num)

  have hleft : c - δ / 2 < c := by
    linarith

  have hnear : dist (c - δ / 2) c < δ := by
    rw [Real.dist_eq]
    have heq : c - δ / 2 - c = -(δ / 2) := by
      ring
    rw [heq, abs_neg, abs_of_pos (by linarith : 0 < δ / 2)]
    linarith

  have houtput := hbound (x := c - δ / 2) hnear
  norm_num [stepAt, hleft, Real.dist_eq] at houtput

theorem step_zero_discontinuous :
    ¬ ContinuousAt (stepAt 0) 0 := by
  exact stepAt_not_continuousAt 0

theorem step_sqrt_two_discontinuous :
    ¬ ContinuousAt (stepAt (Real.sqrt 2)) (Real.sqrt 2) := by
  exact stepAt_not_continuousAt (Real.sqrt 2)


end ContinuityProject
