module

public import Solution

#check (Erdos36UB.erdos_36_upper_exact :
  ∃ f : ℝ → ℝ, Erdos36UB.IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2 : ℝ) 2, Erdos36UB.OverlapInt f x ≤ Erdos36UB.ubExact)
#check (Erdos36UB.erdos_36_upper_decimal :
  ∃ f : ℝ → ℝ, Erdos36UB.IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2 : ℝ) 2, Erdos36UB.OverlapInt f x < Erdos36UB.ubDecimal)
#print Erdos36UB.ubExact
#print Erdos36UB.ubDecimal
#print axioms Erdos36UB.erdos_36_upper_exact
#print axioms Erdos36UB.erdos_36_upper_decimal
#print axioms Erdos36UB.erdos_36_upper_exact_all
