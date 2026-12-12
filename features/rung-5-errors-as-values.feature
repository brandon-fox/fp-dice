Feature: Rung 5, errors as values
  Parsing can fail. Failure is part of the return type, Either ParseError
  Expr, never an exception.

  Scenario: A valid expression
    Given the input "3d6+2"
    When I parse it
    Then I get Right (Add (Dice 3 6) (Lit 2))

  Scenario: Spaces are ignored
    Given the input " 3d6 + 2 "
    When I parse it
    Then I get the same expression as "3d6+2"

  Scenario: Operators group to the left
    Given the input "1d4-1+2"
    When I parse it
    Then I get Right (Add (Sub (Dice 1 4) (Lit 1)) (Lit 2))

  Scenario: Parsing undoes rendering
    Given any left-nested chain of dice and literals
    When I render it and parse the result
    Then I get the original expression back

  Scenario Outline: Invalid input
    Given the input "<input>"
    When I parse it
    Then I get Left <error>

    Examples:
      | input | error              |
      |       | EmptyInput         |
      | 3x6   | UnexpectedChar 1 'x' |
      | 3d6+  | UnexpectedEnd      |
      | 3d    | UnexpectedEnd      |
      | 0d6   | InvalidDie 0 6     |
      | 2d0   | InvalidDie 2 0     |
