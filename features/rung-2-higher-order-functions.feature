Feature: Rung 2, higher-order functions
  Functions take functions and return functions. Counting, enumerating and
  tallying rolls is map, filter, foldr and composition, with no explicit
  recursion beyond rolls.

  Scenario: Counting with a predicate
    Given the rolls 1, 4, 4 and 6
    When I count the even ones with countWhere
    Then I get 3

  Scenario: Every possible roll
    Given 2 dice with 3 sides
    When I list every sequence of rolls
    Then I get 9 sequences, each of length 2

  Scenario: Tallying values
    Given the values 3, 1 and 3
    When I build a histogram
    Then I get 1 once and 3 twice, keys ascending

  Scenario: Ways to make each total
    Given 2 dice with 6 sides
    When I compute sumsOf as histogram composed with totals of rolls
    Then 7 comes up 6 ways
    And the totals run from 2 to 12
