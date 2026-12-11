
import Mathlib

theorem portfolio_return_bounds
    (L U r1 r2 w1 w2 : ℚ)
    (h1 : L ≤ r1)
    (h2 : r1 ≤ U)
    (h3 : L ≤ r2)
    (h4 : r2 ≤ U)
    (h5 : 0 ≤ w1)
    (h6 : 0 ≤ w2)
    (h7 : w1 + w2 = 1) :
    L ≤ w1 * r1 + w2 * r2 ∧
    w1 * r1 + w2 * r2 ≤ U := by
  constructor
  · calc
      L = w1 * L + w2 * L := by
        rw [← add_mul, h7]
        ring
      _ ≤ w1 * r1 + w2 * r2 := by
        gcongr
  · calc
      w1 * r1 + w2 * r2 ≤ w1 * U + w2 * U := by
        gcongr
      _ = U := by
        rw [← add_mul, h7]
        ring


example :
    (1 : ℚ) / 20 ≤
      (2 / 5 : ℚ) * (1 / 10) + (3 / 5 : ℚ) * (1 / 20)
    ∧
    (2 / 5 : ℚ) * (1 / 10) + (3 / 5 : ℚ) * (1 / 20)
      ≤ (1 : ℚ) / 10 := by
  exact portfolio_return_bounds
    (L := 1 / 20)
    (U := 1 / 10)
    (r1 := 1 / 10)
    (r2 := 1 / 20)
    (w1 := 2 / 5)
    (w2 := 3 / 5)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)


example :
    (1 : ℚ) / 20 ≤
      (1 : ℚ) * (1 / 10) + (0 : ℚ) * (1 / 20)
    ∧
    (1 : ℚ) * (1 / 10) + (0 : ℚ) * (1 / 20)
      ≤ (1 : ℚ) / 10 := by
  exact portfolio_return_bounds
    (L := 1 / 20)
    (U := 1 / 10)
    (r1 := 1 / 10)
    (r2 := 1 / 20)
    (w1 := 1)
    (w2 := 0)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)
    (by norm_num)

#print portfolio_return_bounds
#print axioms portfolio_return_bounds
#print sorries portfolio_return_bounds
