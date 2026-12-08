import Mathlib.Order.Monotone.Basic
import Mathlib.Data.Int.Basic

/-- A solution of equation (17) at offset zero, with zero-based indices. -/
structure KimberlingMosesDeviationSolution (u v : ℤ) (k : ℕ) (a b : ℕ → ℕ) : Prop where
  aIncreasing : StrictMono a
  bIncreasing : StrictMono b
  aPositive : ∀ n, 0 < a n
  bPositive : ∀ n, 0 < b n
  disjoint : ∀ i j, a i ≠ b j
  covers : ∀ x, 0 < x → (∃ i, a i = x) ∨ (∃ j, b j = x)
  firstB : b 0 = 1
  equation : ∀ n, (a n : ℤ) = u * (b n : ℤ) + v * (b (n + k) : ℤ)

/-- The signed deviation from the linear term in Section 6. -/
def kimberlingMosesDeviation (u v : ℤ) (a : ℕ → ℕ) (n : ℕ) : ℤ :=
  (a n : ℤ) - (u + v + 1) * (n : ℤ)

/-- Unboundedness below, as expressed by the running minimum in Table 5. -/
def kimberlingMosesDeviationUnboundedBelow (u v : ℤ) (a : ℕ → ℕ) : Prop :=
  ∀ M : ℤ, ∃ n : ℕ, kimberlingMosesDeviation u v a n < M

/-- Unboundedness above, as expressed by the running maximum in Table 5. -/
def kimberlingMosesDeviationUnboundedAbove (u v : ℤ) (a : ℕ → ℕ) : Prop :=
  ∀ M : ℤ, ∃ n : ℕ, M < kimberlingMosesDeviation u v a n

/-- The two directions of the unnumbered Section 6 assertion at offset zero. -/
def wishpool_target_prop : Prop :=
  ∀ (u v : ℤ) (k : ℕ) (a b : ℕ → ℕ),
    1 ≤ u → u ≤ v → 1 ≤ k → (1 < u ∨ 1 < v) →
    KimberlingMosesDeviationSolution u v k a b →
    kimberlingMosesDeviationUnboundedBelow u v a ∧
      kimberlingMosesDeviationUnboundedAbove u v a
