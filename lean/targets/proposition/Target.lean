import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Matrix

/-- The matrix from Eq. (3), with the paper's indices represented by successors in Fin M. -/
noncomputable def guhaMultilayerMatrix (M : ℕ) (C q : ℝ) : Matrix (Fin M) (Fin M) ℝ :=
  fun i j =>
    if i = j then
      1 - C * ((M.choose (j.val + 1) : ℝ) -
        ((M - (j.val + 1)).choose (j.val + 1) : ℝ)) *
        q ^ (j.val + 1) * (1 - q) ^ (M - (j.val + 1))
    else
      -C * ((M.choose (j.val + 1) : ℝ) -
        ((M - (i.val + 1)).choose (j.val + 1) : ℝ)) *
        q ^ (j.val + 1) * (1 - q) ^ (M - (j.val + 1))

/-- Nonnegative masses of total mass one on the nonnegative integer degrees. -/
def guhaIsDegreeDistribution (p : ℕ →₀ ℝ) : Prop :=
  (∀ k, 0 ≤ p k) ∧ p.sum (fun _ pk => pk) = 1

/-- The mean degree of the finitely supported distribution. -/
noncomputable def guhaMeanDegree (p : ℕ →₀ ℝ) : ℝ :=
  p.sum (fun k pk => (k : ℝ) * pk)

/-- The ratio C in Eq. (3). -/
noncomputable def guhaExcessRatio (p : ℕ →₀ ℝ) : ℝ :=
  p.sum (fun k pk => ((k : ℝ) - 1) * (k : ℝ) * pk) / guhaMeanDegree p

/-- The determinant root uniqueness conjecture for finitely supported degree laws. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℕ, 1 ≤ M → ∀ p : ℕ →₀ ℝ, guhaIsDegreeDistribution p →
    0 < guhaMeanDegree p → 1 < guhaExcessRatio p →
      ∃! q : ℝ, q ∈ Set.Icc 0 1 ∧ (guhaMultilayerMatrix M (guhaExcessRatio p) q).det = 0
