import Mathlib

noncomputable def giniTraceNormBound (d : ℕ) (x : ℝ) : ℝ :=
  1 - Real.sqrt (1 - ((x - 1) / ((d : ℝ) - 1))^2)

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    MonotoneOn (giniTraceNormBound d) (Set.Icc (1 : ℝ) (d : ℝ)) ∧
    ConvexOn ℝ (Set.Icc (1 : ℝ) (d : ℝ)) (giniTraceNormBound d)
