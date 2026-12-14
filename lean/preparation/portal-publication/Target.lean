import Mathlib

def wishpool_target_prop : Prop :=
  let hasseGraph (n : ℕ) (order : PartialOrder (Fin n)) : SimpleGraph (Fin n) :=
    let lt := @LT.lt (Fin n) order.toPreorder.toLT
    SimpleGraph.fromRel fun a b => lt a b ∧ ¬ ∃ c, lt a c ∧ lt c b
  let coefficient (n : ℕ) (order : PartialOrder (Fin n)) (degree : ℕ) : ℕ :=
    let lt := @LT.lt (Fin n) order.toPreorder.toLT
    Nat.card {f : Fin n → Fin (n - 1) //
      (∀ a b, lt a b → f a < f b) ∧
      Finset.sum Finset.univ (fun a : Fin n => (f a).val) = degree}
  ∀ (n : ℕ) (P Q : PartialOrder (Fin n)),
    2 ≤ n →
    (hasseGraph n P).IsTree →
    (hasseGraph n Q).IsTree →
    (∀ degree : ℕ, coefficient n P degree = coefficient n Q degree) →
    ∃ e : Fin n ≃ Fin n, ∀ a b : Fin n,
      @LE.le (Fin n) P.toPreorder.toLE a b ↔
        @LE.le (Fin n) Q.toPreorder.toLE (e a) (e b)
