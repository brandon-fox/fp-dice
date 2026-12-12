Feature: Rung 4, type classes
  A distribution is a container of outcomes with probabilities. Making it a
  Functor lets ordinary functions work on outcomes. Pretty is a class of
  your own.

  Scenario: A fair die
    Given the faces 1 to 6
    When I make a uniform distribution and normalize it
    Then each face has probability 1/6

  Scenario: Duplicates add up
    Given the values 2, 1 and 2
    When I make a uniform distribution and normalize it
    Then 1 has probability 1/3 and 2 has probability 2/3

  Scenario: Mapping over outcomes
    Given any distribution
    When I fmap a function over it
    Then the probabilities are unchanged
    And fmap id changes nothing
    And fmap of a composition equals composing the fmaps

  Scenario: Probability of an event
    Given a fair d6
    When I ask for the probability of an even roll
    Then I get 1/2

  Scenario: Pretty printing
    Given the normalized distribution of 1, 2 and 2
    When I pretty print it
    Then I get the lines "1 33.33%" and "2 66.67%"
