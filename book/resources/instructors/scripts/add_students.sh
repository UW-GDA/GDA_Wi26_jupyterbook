#!/usr/bin/env bash
# Add every student in a roster to the course's student team in the GitHub organization.
# Students who are not yet members of the organization get an email invitation to join it.
# This replaces the "Github Starter Course" assignment, which was how students joined the
# organization when GitHub Classroom was in use.
#
# Usage:   ./add_students.sh ORG STUDENT_TEAM ROSTER
# Example: ./add_students.sh UW-GDA w2027_students roster.csv
#
# ROSTER is a CSV file with a header line and the GitHub username in the first column
# (see roster_example.csv). Needs the GitHub CLI (gh), signed in as an organization owner.
# Prints one line per student with the membership state: "active", or "pending" until the
# student accepts the invitation.
set -euo pipefail

if [ $# -ne 3 ]; then
  awk 'NR > 1 && /^#/ { print; next } NR > 1 { exit }' "$0"
  exit 1
fi
org=$1
team=$2
roster=$3

# Read the roster on file descriptor 3, so that gh cannot read it from standard input.
while read -r user <&3; do
  state=$(gh api -X PUT "orgs/$org/teams/$team/memberships/$user" -f role=member --jq .state) \
    || { echo "$user: FAILED (check the username)"; continue; }
  echo "$user: $state"
done 3< <(tail -n +2 "$roster" | cut -d, -f1 | tr -d '\r ' | grep -v '^$')
