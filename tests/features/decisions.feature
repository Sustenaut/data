@adr-0001
Feature: The decision log
  Every pull request adds a Y-statement to docs/decisions/y/, linked to the
  ADRs and plans it builds on and naming its contexts. A scenario tagged
  with an ADR's number encodes it. bin/decisions checks it all, keeps
  TIMELINE.md written from it, and is the guard CI runs on every pull
  request (ADR 0001).

  Background:
    Given a decision log with ADR 0001, the plan first-plan and the context ingest

  Scenario: A whole statement passes once the timeline is written
    Given a Y-statement 2026-12-04-pick-x
    When the timeline is written
    And the log is checked
    Then the check passes
    And the timeline lists "Pick x" under 2026-12-04, linking ADR 0001 and the plan first-plan
    And the timeline lists "Pick x" under the context ingest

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
      | in the context billing         | context billing is not in      |
      | without a context              | `context` is missing           |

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

  Scenario: A scenario tagged with an ADR is listed under it
    Given a Y-statement 2026-12-04-pick-x
    And a feature tagged @adr-0001 with the scenario "Pick x works"
    When the timeline is written
    And the log is checked
    Then the check passes
    And the timeline says ADR 0001 is tested by 1 scenario
    And the scenarios tagged with ADR 0001 are "Pick x works"

  Scenario Outline: A scenario tagged with an ADR that doesn't hold fails the check
    Given a Y-statement 2026-12-04-pick-x
    And <adr>
    And a feature tagged <tag> with the scenario "Pick x works"
    When the log is checked
    Then the check fails, saying "<why>"

    Examples:
      | adr                       | tag       | why                                  |
      | ADR 0001 as it is         | @adr-0009 | tagged @adr-0009, which is not in    |
      | ADR 0001 superseded       | @adr-0001 | which is superseded by ADR 0002      |

  Scenario: The guard lists the scenarios that encode the ADRs a new statement links
    Given a Y-statement 2026-12-04-pick-x, committed on the base branch
    And a feature tagged @adr-0001 with the scenario "Pick x works"
    And a pull request that adds the Y-statement 2026-12-05-pick-y
    When the guard compares the pull request with its base
    Then the guard passes
    And the guard lists "Pick x works" under ADR 0001
