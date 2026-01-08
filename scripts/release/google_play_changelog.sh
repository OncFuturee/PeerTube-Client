#!/bin/bash
version_line=$(grep -oP 'version: \K[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+' pubspec.yaml)
build_number=$(echo "$version_line" | cut -d'+' -f2)

for langcode in metadata/*; do
    langcode=$(basename "$langcode")

    input_file="metadata/$langcode/changelogs/$build_number.txt"

    # Check if the input file exists
    if [[ -f "$input_file" ]]; then
        changelog_content=$(<"$input_file")

        echo "<$langcode>"
        echo "$changelog_content"
        echo "</$langcode>"
    else
        echo "Changelog file for $langcode and build number $build_number not found."
    fi
done
