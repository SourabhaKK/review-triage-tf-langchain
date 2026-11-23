#!/usr/bin/env bash
# Create or update the label set from docs/TICKETS.md and docs/VERSIONING.md in agent-ops.
# Run it in a clone of the repo, signed in with gh:  bash scripts/sync_labels.sh
# `--force` updates a label that already exists, so the script can run again safely.
set -euo pipefail

label() {
  gh label create "$1" --color "$2" --description "$3" --force
}

label "fix" "d73a4a" "Ticket type: a bug or gap to repair"
label "feature" "0e8a16" "Ticket type: new capability"
label "major" "5319e7" "Ticket type: big upgrade such as a new pipeline stage"
label "size:S" "c2e0c6" "About one evening"
label "size:M" "fef2c0" "Two or three evenings"
label "size:L" "f9d0c4" "A weekend or more, with checkpoints"
label "offered" "bfd4f2" "Shown in a daily list"
label "in-progress" "fbca04" "A branch or pull request references it"
label "needs-definition" "e99695" "No evidence or no machine-checkable done-when"
label "agent-proposed" "d4c5f9" "Filed by the system"
label "weekend" "1d76db" "Chosen for the weekend slot"
label "bump:major" "b60205" "Release override: major"
label "bump:minor" "0052cc" "Release override: minor"
label "bump:patch" "0e8a16" "Release override: patch"
label "bump:none" "cccccc" "Release override: no release"
label "breaking" "b60205" "Incompatible change; raises the release to major"
label "security" "ee0701" "Security fix; at least a patch release"
label "release:1.0" "006b75" "Promotes the version to 1.0.0"
label "research" "5319e7" "Research-thread ticket"
label "upgrade" "0075ca" "Upgrade ticket"
