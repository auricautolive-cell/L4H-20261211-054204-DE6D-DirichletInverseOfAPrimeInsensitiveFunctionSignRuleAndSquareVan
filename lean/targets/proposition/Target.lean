import Mathlib

/-- Lemma (support): let `p` be prime, `f(1)=1` and `f(pn)=f(n)` for every `n ≥ 1`.
For the Dirichlet inverse `g = f⁻¹` (encoded as any `g` with `f * g = 1 = ε`) and
`p ∤ m`, we have `g(pm) = -g(m)` and `g(p^r m) = 0` for `r ≥ 2`. -/
def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime →
    ∀ f g : ArithmeticFunction ℤ,
      f 1 = 1 →
      (∀ n : ℕ, 1 ≤ n → f (p * n) = f n) →
      f * g = 1 →
      ∀ m : ℕ, 1 ≤ m → ¬ p ∣ m →
        g (p * m) = - g m ∧ ∀ r : ℕ, 2 ≤ r → g (p ^ r * m) = 0
