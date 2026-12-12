import Mathlib

open scoped Classical

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    let primes := n.primeFactors
    let radical := primes.prod id
    let types := (primes.powerset.erase ∅).erase primes
    let weight (A : Finset ℕ) : ℕ :=
      (n / radical) * (primes \ A).prod (fun p => p - 1)
    let maximalIntersecting (family : Finset (Finset ℕ)) : Prop :=
      (∀ A ∈ family, ∀ B ∈ family, (A ∩ B).Nonempty) ∧
        ∀ A ∈ types, (∀ B ∈ family, (A ∩ B).Nonempty) → A ∈ family
    let coeff (j : ℕ) : ℕ :=
      (types.powerset.filter fun family =>
        maximalIntersecting family ∧ family.sum weight = j).card
    ∀ j : ℕ, coeff j * coeff (j + 2) ≤ coeff (j + 1) ^ 2
