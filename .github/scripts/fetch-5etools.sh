#!/bin/sh
# Fetch the data directory of the 5etools source, for the data tests to decode.
#
# Usage: fetch-5etools.sh DESTINATION [REF]
#
# REF defaults to the tag pinned in .github/5etools-version. Pass HEAD to fetch the latest upstream data.
# Running it again on the same DESTINATION updates the checkout to REF.

set -eu

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "Usage: $0 DESTINATION [REF]" >&2
    exit 64
fi

destination=$1
ref=${2:-$(cat "$(dirname "$0")/../5etools-version")}
url=https://github.com/5etools-mirror-3/5etools-src

git init --quiet "$destination"
cd "$destination"
git remote add origin "$url" 2>/dev/null || git remote set-url origin "$url"
git sparse-checkout set --no-cone /data/
git fetch --quiet --depth 1 --filter=blob:none origin "$ref"
git checkout --quiet --detach FETCH_HEAD
echo "5etools data at $ref ($(git rev-parse --short HEAD)) in $destination"
