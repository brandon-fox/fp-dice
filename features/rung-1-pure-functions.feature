Feature: Rung 1, pure functions and recursion
  A die is a list of faces. Totals and averages come from plain functions
  with no side effects, written by explicit recursion.

  Scenario: Listing the faces of a die
    Given a die with 6 sides
    When I list its faces
    Then I get 1, 2, 3, 4, 5 and 6 in order

  Scenario: A die with no sides
    Given a die with 0 sides
    When I list its faces
    Then I get an empty list

  Scenario: Totalling rolls by recursion
    Given the rolls 2, 5 and 6
    When I total them without using sum
    Then I get 13

  Scenario: The average roll
    Given a die with 6 sides
    When I take its mean
    Then I get exactly 7/2
