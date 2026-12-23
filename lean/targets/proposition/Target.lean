import Mathlib.Data.Nat.Find
import Mathlib.Logic.Function.Iterate

def caveneyLucas (i : ℕ) : ℕ :=
  ((fun v : ℕ × ℕ => (v.2, v.1 + v.2))^[i] (2, 1)).1

def caveneyGreedy : ℕ → ℕ → List ℕ
  | 0, _ => []
  | _ + 1, 0 => []
  | _ + 1, 1 => [1]
  | _ + 1, 2 => [0]
  | fuel + 1, m + 3 =>
    let x := m + 3
    let i := Nat.findGreatest (fun j => caveneyLucas j ≤ x) x
    i :: caveneyGreedy fuel (x - caveneyLucas i)

def caveneyDigits (x : ℕ) : List ℕ := caveneyGreedy x x

def caveneyShift (x : ℕ) : Option ℕ :=
  let digits := caveneyDigits x
  if 0 ∈ digits then none
  else
    let moved := digits.map (fun j => j - 1)
    let y := (moved.map caveneyLucas).sum
    if caveneyDigits y = moved then some y else none

def caveneyStep (x : ℕ) : ℕ := (caveneyShift x).getD (2 * x)

def caveneyFirstReturn (x p : ℕ) : Prop :=
  0 < p ∧ caveneyStep^[p] x = x ∧
  ∀ j : ℕ, 0 < j → j < p → caveneyStep^[j] x ≠ x

def wishpool_target_prop : Prop :=
  caveneyFirstReturn 23 132 ∧ caveneyFirstReturn 70 122
