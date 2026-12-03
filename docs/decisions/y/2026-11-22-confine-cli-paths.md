---
date: 2026-11-22
title: Confine the command's paths to the working directory
context: [ingest, security]
adr: [0017]
plan: []
pr: [1, 4, 13]
decided-by: the agent, after Sonar flagged it
tags: [agent-experience]
reconstructed: true
---

In the context of a `data` command run by people, workflows and AI agents,
facing Sonar's "Path Traversal via faulty LLM-supplied CLI arguments", we
decided for refusing any pipeline, corrections or `--copy-to` path outside
the working directory or of the wrong type, and neglected trusting the
caller, to achieve a command an agent can't be steered into reading or
overwriting other files with, accepting an extra copy step for people who
want a file elsewhere.
