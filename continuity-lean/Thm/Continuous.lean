import Mathlib

/-!
# Exploring continuity in Mathlib

Inspect the library definitions and their
epsilon-delta characterizations.
-/

-- Inspect the actual definitions.
#print Continuous
#print ContinuousAt

-- Inspect equivalent formulations.
#check continuous_def
#check continuous_iff_continuousAt
#check Metric.continuousAt_iff
#check Metric.continuous_iff
