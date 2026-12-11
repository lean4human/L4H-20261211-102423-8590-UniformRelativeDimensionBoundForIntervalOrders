import Mathlib

def wishpool_target_prop : Prop :=
  ∃ upperBound : ℝ, 0 ≤ upperBound ∧
    ∀ (cardinality : ℕ) (posetLE : Fin cardinality → Fin cardinality → Prop),
      (∀ x, posetLE x x) →
      (∀ x y, posetLE x y → posetLE y x → x = y) →
      (∀ x y z, posetLE x y → posetLE y z → posetLE x z) →
      (∃ leftEndpoint rightEndpoint : Fin cardinality → ℝ,
        (∀ x, leftEndpoint x < rightEndpoint x) ∧
        (∀ x y, posetLE x y ↔ x = y ∨ rightEndpoint x < leftEndpoint y)) →
      ∃ linearExtensions : Finset (List (Fin cardinality)),
        (∀ orderedElements ∈ linearExtensions, orderedElements.Nodup) ∧
        (∀ x y, ∃ orderedElements ∈ linearExtensions, x ∈ orderedElements ∧ y ∈ orderedElements) ∧
        (∀ x y, posetLE x y ↔
          ∀ orderedElements ∈ linearExtensions, ∀ (i j : Fin orderedElements.length),
            orderedElements.get i = x → orderedElements.get j = y → i ≤ j) ∧
        Finset.sum linearExtensions (fun orderedElements => (orderedElements.length : ℝ)) ≤ upperBound * (cardinality : ℝ)
