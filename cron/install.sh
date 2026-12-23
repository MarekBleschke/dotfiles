#!/bin/sh
set -eu

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

current="$work_dir/current"
updated="$work_dir/updated"
errors="$work_dir/errors"

if ! LC_ALL=C crontab -l >"$current" 2>"$errors"; then
    missing="no crontab for $(id -un)"
    case "$(cat "$errors")" in
        "$missing"|"crontab: $missing") : >"$current" ;;
        *) cat "$errors" >&2; exit 1 ;;
    esac
fi

uv_job='0 12 * * 1 /opt/homebrew/bin/mise exec -- uv cache prune # dotfiles:uv-cache-prune'
awk -v uv_job="$uv_job" '
    /^[[:blank:]]*[^#[:blank:]].*[[:blank:]]# dotfiles:uv-cache-prune[[:blank:]]*$/ {
        if (!found) print uv_job
        found = 1
        next
    }
    { print }
    END {
        if (!found) print uv_job
    }
' "$current" >"$updated"

if ! cmp -s "$current" "$updated"; then
    crontab "$updated"
fi
