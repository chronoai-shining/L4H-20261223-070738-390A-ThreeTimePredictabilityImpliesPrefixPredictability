import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Prod

open scoped BigOperators

def validOutcomeDistribution {Ω : Type} [Fintype Ω] (p : Ω → ℝ) : Prop :=
  (∀ s, 0 ≤ p s) ∧ (∑ s, p s) = 1

def perfectlyPredictable {Ω : Type} (p : Ω → ℝ) : Prop :=
  ∀ s, p s = 0 ∨ p s = 1

def wishpool_target_prop : Prop :=
  ∀ (P : Bool × Bool × Bool → ℝ) (p12 : Bool × Bool → ℝ),
    validOutcomeDistribution P → perfectlyPredictable P →
    (∀ a b, p12 (a,b)=∑ c : Bool, P (a,b,c)) →
    perfectlyPredictable p12
