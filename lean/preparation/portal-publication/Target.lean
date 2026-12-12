import Mathlib

def wishpool_target_prop : Prop := (
let L : ℕ → ℕ := fun n => (Finset.Icc 1 n).lcm (fun k => k)
let a : ℕ → ℕ := fun n => (Finset.Icc 1 n).sum (fun k => L n / k)
Set.Infinite {n : ℕ | 1 ≤ n ∧ 1 < Nat.gcd (a n) (L n)}

)
