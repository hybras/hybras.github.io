# List recipes
default:
    @just --list

# Create a dated draft, e.g. just new tweets "Bird Wings Again"
new $section $title:
    #!/usr/bin/env bash
    set -euo pipefail
    file="content/${section}/$(date +%F)-${title// /-}.adoc"
    hugo new content "${file}"
    # The archetype derives the title from the filename, so drop the date from it
    sed -i '' -E '/^title:/s/[0-9]{4} [0-9]{2} [0-9]{2} //' "${file}"
