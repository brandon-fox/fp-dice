Feature: Rung 3, algebraic data types and pattern matching
  A dice expression is a sum type. Every function over it is one equation
  per constructor.

  Scenario: Rendering an expression
    Given the expression Add (Dice 3 6) (Lit 2)
    When I render it
    Then I get "3d6+2"

  Scenario: Rendering a chain
    Given the expression Add (Sub (Dice 2 6) (Lit 1)) (Dice 1 4)
    When I render it
    Then I get "2d6-1+1d4"

  Scenario: Bounds of dice
    Given n dice with s sides
    When I take the bounds
    Then the lowest total is n and the highest is n times s

  Scenario: Bounds under subtraction
    Given the expression 2d6-1
    When I take the bounds
    Then the lowest total is 1 and the highest is 11
