Feature: The decision log
  Every pull request adds a Y-statement to docs/decisions/y/, linked to the
  ADRs and plans it builds on. bin/decisions checks each statement, keeps
  TIMELINE.md written from them, and is the guard CI runs on every pull
  request (ADR 0001).

  Background:
    Given a decision log with ADR 0001 and the plan first-plan

  Scenario: A whole statement passes once the timeline is written
    Given a Y-statement 2026-12-04-pick-x
    When the timeline is written
    And the log is checked
    Then the check passes
    And the timeline lists "Pick x" under 2026-12-04, linking ADR 0001 and the plan first-plan

  Scenario Outline: A broken statement fails the check, saying why
    Given a Y-statement 2026-12-04-pick-x, <broken>
    When the log is checked
    Then the check fails, saying "<why>"

    Examples:
      | broken                         | why                            |
      | without "and neglected"        | lacks “and neglected           |
      | without "accepting"            | lacks “accepting               |
      | linking ADR 0009               | ADR 0009 is not in             |
      | linking the plan no-such-plan  | plan no-such-plan is not in    |
      | dated 2026-12-05               | differs from the file name's   |
      | without an ADR                 | `adr` is missing               |
      | with the field owner           | `owner` is not a field         |

  Scenario: A statement added after the timeline was written fails the check
    Given a Y-statement 2026-12-04-pick-x
    And the timeline is written
    And a Y-statement 2026-12-05-pick-y
    When the log is checked
    Then the check fails, saying "TIMELINE.md is out of date"

  Scenario Outline: The guard fails a pull request that adds no statement
    Given a Y-statement 2026-12-04-pick-x, committed on the base branch
    And a pull request that <change>
    When the guard compares the pull request with its base
    Then the guard <result>

    Examples:
      | change                                        | result                                    |
      | changes only code                             | fails, saying "adds no Y-statement"       |
      | edits the existing statement                  | fails, saying "adds no Y-statement"       |
      | adds the Y-statement 2026-12-05-pick-y        | passes                                    |
