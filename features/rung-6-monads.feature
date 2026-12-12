Feature: Rung 6, monads and the IO edge
  Dist becomes a monad: a second experiment can depend on the first
  outcome. Evaluation is pure do-notation over Dist. IO lives only in main,
  which acts on a decision made by the pure function run.

  Scenario: Monad laws
    Given any distribution and two dependent experiments
    Then pure x >>= f equals f x
    And d >>= pure equals d
    And binding twice in sequence equals binding a combined experiment

  Scenario: Evaluating a single die
    Given the expression 1d6
    When I evaluate it
    Then each total 1 to 6 has probability 1/6

  Scenario: Evaluating two dice
    Given the expression 2d6
    When I evaluate it
    Then a total of 7 has probability 1/6

  Scenario: Totals stay in bounds
    Given any expression
    When I evaluate it
    Then every total lies within its bounds
    And the probabilities sum to 1

  Scenario: The command line
    Given the arguments ["1d2"]
    When I run the program
    Then it prints "1 50.00%" and "2 50.00%" and exits 0

  Scenario: The command line rejects bad input
    Given no arguments, or the argument "3d0"
    When I run the program
    Then it writes an error to stderr and exits 1
