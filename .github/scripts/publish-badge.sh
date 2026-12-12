#!/bin/sh
# Publishes the shields.io endpoint badge for the README to the badges branch: the pinned 5etools version when the
# build succeeded, "failed" otherwise.
#
# Usage: publish-badge.sh RESULT

set -eu

if [ "$1" = success ]; then
    message=$(cat "$(dirname "$0")/../5etools-version")
    color=brightgreen
else
    message=failed
    color=red
fi

git checkout --quiet --orphan badges
git rm -r --quiet --force .
printf '{"schemaVersion":1,"label":"5etools","message":"%s","color":"%s"}\n' "$message" "$color" > 5etools.json
git add 5etools.json
git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
    commit --quiet --message "Update 5etools badge"
git push --force origin badges
