#!/usr/bin/env bash
set -euo pipefail 

usage() {
    cat <<EOF
Usage: $(basename "$0") [--major|-m] [--minor|-n] [--patch|-p]

Increment the version in pubspec.yaml, create changelog files,
commit, tag, and push.  An editor will open for each new changelog.
EOF
    exit 1
}

# Parse options ----------------------------------------------------
increment_major=false
increment_minor=false
increment_patch=false

while (( $# )); do
    case "$1" in
        --major|-m) increment_major=true ;;
        --minor|-n) increment_minor=true ;;
        --patch|-p) increment_patch=true ;;
        *) echo "Invalid option: $1" >&2; usage ;;
    esac
    shift
done

[[ "$increment_major" == false && "$increment_minor" == false && "$increment_patch" == false ]] && usage

# Extract current version -------------------------------------------
if ! version_line=$(grep -Po '^version:\s*\K[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+' pubspec.yaml); then
    echo "Could not find a version line in pubspec.yaml" >&2
    exit 1
fi

current_version=${version_line%%+*}
current_build_number=${version_line##*+}

IFS='.' read -r major minor patch <<<"$current_version"

# Increment ---------------------------------------------------------
if $increment_major; then
    major=$((major + 1))
    minor=0
    patch=0
elif $increment_minor; then
    minor=$((minor + 1))
    patch=0
elif $increment_patch; then
    patch=$((patch + 1))
fi

new_build_number=$((current_build_number + 1))
new_version="${major}.${minor}.${patch}"

# Update pubspec.yaml ------------------------------------------------
sed -i.bak -E "s/^version:\s*.*/version: ${new_version}+${new_build_number}/" pubspec.yaml
rm -f pubspec.yaml.bak   # keep repo clean

echo "Version updated to ${new_version}+${new_build_number}"

# -----------------------------------------------------------------
# Interactive editing of the changelog files
# -----------------------------------------------------------------
edit_changelog () {
    local path="$1"
    mkdir -p "$(dirname "$path")"
    [[ -e "$path" ]] || >"$path"
    ${EDITOR:-vi} "$path"
}

edit_changelog "metadata/en-US/changelogs/${new_build_number}.txt"
edit_changelog "metadata/fr-FR/changelogs/${new_build_number}.txt"

# Git workflow ------------------------------------------------------
git add pubspec.yaml \
        "metadata/en-US/changelogs/${new_build_number}.txt" \
        "metadata/fr-FR/changelogs/${new_build_number}.txt"

git commit -m "chore(bump): ${new_version}+${new_build_number}"
git push

git checkout master
git pull origin master
git merge develop
git push origin master

git tag -a "v${new_version}" -m "version ${new_version}"
git push origin "v${new_version}"

git checkout develop