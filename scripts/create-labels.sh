#!/usr/bin/env bash
# Creates or updates the review labels in josh-journal/josh-reviews.
# Requires the GitHub CLI (gh) authenticated with write access to the repository.
# Usage: scripts/create-labels.sh [owner/repository]
set -euo pipefail

repo="${1:-josh-journal/josh-reviews}"

label() {
  gh label create "$1" --repo "$repo" --color "$2" --description "$3" --force
}

# Stages and status
label "pre-review"         "c5def5" "Screening and reviewer recruitment"
label "review"             "0e8a16" "Open review in progress"
label "pilot"              "fbca04" "JOSH pilot submission"
label "waitlisted"         "ededed" "Waiting for an editor or reviewers"
label "paused"             "d4c5f9" "Review paused at the authors' request"
label "accepted"           "1d76db" "Accepted in the pilot"
label "rejected"           "b60205" "Rejected or out of scope"

# Contribution type
label "hardware-metapaper" "5319e7" "Hardware metapaper"

# Technical areas
label "electronics"        "f9d0c4" "Electronics, PCB design"
label "mechanical"         "f9d0c4" "Mechanical design, CAD, fabrication"
label "instrumentation"    "f9d0c4" "Sensors, instrumentation, metrology"
label "robotics"           "f9d0c4" "Robotics, control, mechatronics"
label "embedded-firmware"  "f9d0c4" "Embedded systems, firmware, FPGA"
label "3d-printing"        "f9d0c4" "3D-printed hardware"
label "education"          "f9d0c4" "Educational hardware for research"

echo "Labels created or updated in $repo"
