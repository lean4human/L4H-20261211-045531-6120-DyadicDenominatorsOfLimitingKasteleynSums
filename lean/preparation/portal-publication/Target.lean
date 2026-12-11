import Mathlib

def wishpool_target_prop : Prop :=
  let hInfinity : ℕ → ℕ → ℚ := fun c1 c2 =>
    let x : ℚ := c1
    let y : ℚ := c2
    let lower : ℤ := (c1 : ℤ) - 2 * (c2 : ℤ) + 2
    let intervalProduct : ℤ → ℚ := fun upper =>
      Finset.prod (Finset.Icc lower upper) (fun k => (k : ℚ))
    let catalan : ℚ := (Nat.choose (2 * (c1 - 1)) (c1 - 1) : ℚ) / x
    let prefactor : ℚ :=
      (-1 : ℚ) ^ (c1 - 1) * (3 * x - 1) * (3 * y - 1) * (x - y) /
        ((2 : ℚ) ^ (2 * c1 - 1) * (Nat.factorial (c1 + c2) : ℚ))
    let initial : ℚ :=
      (x + 1) * intervalProduct (2 * (c1 : ℤ) - (c2 : ℤ) - 2)
    let corrections : ℚ :=
      Finset.sum (Finset.Ico (1 : ℕ) c2) fun j =>
        let t : ℚ := j
        let xOne : ℚ :=
          -12 * x ^ 3 - 6 * x ^ 2 * (4 * t - 3) -
            2 * x * (12 * t ^ 2 - 10 * t - 1) -
            2 * (3 * t + 2) * (2 * t - 1) * (t - 1)
        let numerator : ℚ :=
          (-1 : ℚ) ^ (j + 1) * catalan * xOne * t *
            (Nat.factorial (2 * c1 - c2 - 2) : ℚ) *
            (Nat.factorial (c1 + j - 2) : ℚ) * (Nat.factorial (2 * j) : ℚ)
        let denominator : ℚ :=
          (2 : ℚ) ^ (2 * j + 2) * (Nat.factorial (j + 1) : ℚ) *
            (Nat.factorial (2 * c1 - j - 2) : ℚ) *
            (Nat.factorial j : ℚ) * (2 * t - 1)
        numerator / denominator * intervalProduct ((c1 : ℤ) - 2 * (j : ℤ) - 1)
    prefactor * (initial + corrections)
  ∀ c1 c2 : ℕ, 1 ≤ c2 → c2 < c1 →
    ∃ m : ℤ, hInfinity c1 c2 = (m : ℚ) / (2 : ℚ) ^ (2 * c1 + 2 * c2 - 2)
