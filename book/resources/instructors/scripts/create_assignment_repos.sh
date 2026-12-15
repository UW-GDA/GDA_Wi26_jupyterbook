#!/usr/bin/env bash
# Create one private assignment repository per student from a starter-code template
# repository, the way GitHub Classroom did. For each student in the roster, the script:
#   1. creates ORG/ASSIGNMENT-USERNAME from the template ORG/ASSIGNMENT;
#   2. creates a "feedback" branch at the starter-code commit;
#   3. adds an empty commit to the default branch and opens a pull request named
#      "Feedback" from the default branch into "feedback", so the pull request shows
#      everything the student changes (ReviewNB uses this pull request);
#   4. gives the student write access, and gives INSTRUCTOR_TEAM, if set, maintain access.
# Students who already have a repository for the assignment are skipped, so the script
# can be run again after adding students to the roster.
#
# Usage:   [INSTRUCTOR_TEAM=team] ./create_assignment_repos.sh ORG ASSIGNMENT ROSTER
# Example: INSTRUCTOR_TEAM=w2027_instructors ./create_assignment_repos.sh UW-GDA 02_Python_Core_Packages roster.csv
#
# ASSIGNMENT is the name of the starter-code repository, which must be marked as a
# template repository (Settings -> Template repository). ROSTER is a CSV file with a
# header line and the GitHub username in the first column (see roster_example.csv).
# Needs the GitHub CLI (gh), signed in as an organization owner. Prints the URL of each
# new repository.
set -euo pipefail

if [ $# -ne 3 ]; then
  awk 'NR > 1 && /^#/ { print; next } NR > 1 { exit }' "$0"
  exit 1
fi
org=$1
assignment=$2
roster=$3

branch=$(gh api "repos/$org/$assignment" --jq .default_branch)
is_template=$(gh api "repos/$org/$assignment" --jq .is_template)
if [ "$is_template" != "true" ]; then
  echo "$org/$assignment is not a template repository: turn on Settings -> Template repository" >&2
  exit 1
fi

# Read the roster on file descriptor 3, so that gh cannot read it from standard input.
while read -r user <&3; do
  repo="$org/$assignment-$user"
  if gh api "repos/$repo" --silent 2>/dev/null; then
    echo "$user: $repo exists, skipped"
    continue
  fi

  gh repo create "$repo" --private --template "$org/$assignment" >/dev/null

  # GitHub copies the template in the background, so wait for the first commit.
  sha=""
  for _ in $(seq 1 30); do
    sha=$(gh api "repos/$repo/git/ref/heads/$branch" --jq .object.sha 2>/dev/null) && break
    sleep 2
  done
  if [ -z "$sha" ]; then
    echo "$user: FAILED, $repo has no $branch branch after 60 s" >&2
    continue
  fi

  gh api "repos/$repo/git/refs" -f ref=refs/heads/feedback -f sha="$sha" --silent

  tree=$(gh api "repos/$repo/git/commits/$sha" --jq .tree.sha)
  new=$(gh api "repos/$repo/git/commits" -f message="Set up feedback pull request" \
    -f tree="$tree" -f "parents[]=$sha" --jq .sha)
  gh api -X PATCH "repos/$repo/git/refs/heads/$branch" -f sha="$new" --silent

  gh api "repos/$repo/pulls" -f title=Feedback -f head="$branch" -f base=feedback \
    -f body="Instructors leave feedback on your work in this pull request. Do not merge or close it until the assignment has been graded." \
    --silent

  gh api -X PUT "repos/$repo/collaborators/$user" -f permission=push --silent \
    || echo "$user: could not add $user as a collaborator on $repo" >&2
  if [ -n "${INSTRUCTOR_TEAM:-}" ]; then
    gh api -X PUT "orgs/$org/teams/$INSTRUCTOR_TEAM/repos/$repo" -f permission=maintain --silent
  fi

  echo "$user: https://github.com/$repo"
done 3< <(tail -n +2 "$roster" | cut -d, -f1 | tr -d '\r ' | grep -v '^$')
