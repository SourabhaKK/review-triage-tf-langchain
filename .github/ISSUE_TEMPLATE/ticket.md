---
name: Ticket
about: A unit of work with everything Claude Code needs to start
labels: ""
---

Type: fix | feature | major
Size: S | M | L
Source: auditor | paper | tool-gap | manual
Evidence: file, line, command output or quoted source
What: the gap in two or three sentences
Why: what breaks without it, and the rubric item or paper it comes from
How: approach, tools, alternatives considered
Concepts to learn: two or three pointers
Predict first: one question to answer before asking Claude
Done when: machine-checkable items (CI check names, a metric and threshold, a test that must exist)
Checkpoints (L only): list
Claude Code brief: relevant files, constraints, how to run checks
Paste line: Work on <owner>/<repo>#<n>. Read it with gh issue view <n>.
