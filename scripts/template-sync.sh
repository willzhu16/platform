#!/usr/bin/env bash
# Update a generated repo's template files to a platform release with `copier update`.
#
#   bash scripts/template-sync.sh <ref> [repo-dir]
#
# Template fixes reach an existing repo only through `copier update`. Until now that was a
# monthly checklist item, and it did not happen: on 2026-10-29 canary-worker still recorded
# v1.7.0 (2026-09-11), seven releases behind. The reusable template-sync.yml runs this weekly
# in every generated repo and opens what it changes as one PR, the way athena-sync does for
# the instruction files.
#
# Prints one line saying what happened:
#
#   current <ref>                         the repo already records <ref>; nothing ran
#   updated <old> -> <ref>                files changed and none carries a conflict
#   conflicts <old> -> <ref>: <files>     copier could not merge these; the PR shows markers
#
# The repo must be a clean git checkout, untracked files included, or copier refuses to run.
# A lockfile is refreshed after the update when its manifest changed and the package manager
# is on PATH, because the templates ship no lockfile and a stale one fails `--frozen-lockfile`
# in CI before anything useful is checked.
#
# Sourcing this file defines the functions and runs nothing, so tests call them directly.

set -uo pipefail

# The template version a repo was last rendered or updated from.
template_sync_recorded() { # $1=repo dir
  awk '/^_commit:/ { sub(/^_commit:[[:space:]]*/, ""); gsub(/["'\'']/, ""); print; exit }' \
    "$1/.copier-answers.yml"
}

# Changed files carrying copier's inline conflict markers, plus any .rej it left, one per line.
template_sync_conflicts() { # $1=repo dir
  local file
  while IFS= read -r file; do
    [ -f "$1/$file" ] || continue
    case "$file" in
      *.rej) printf '%s\n' "$file"; continue ;;
    esac
    if grep -qE '^(<<<<<<< |>>>>>>> )' "$1/$file"; then
      printf '%s\n' "$file"
    fi
  done < <(git -C "$1" status --porcelain --untracked-files=all | cut -c4-)
}

# The one call to copier, kept apart so tests can stand it in.
template_sync_copier() { # $@=copier arguments, run inside the repo
  uvx --from copier copier "$@"
}

# The URL copier fetches the template from: `_src_path` with copier's `gh:` shorthand expanded
# the way copier expands it. A full URL or a local path is used as written.
template_sync_source() { # $1=repo dir
  local source
  source="$(awk '/^_src_path:/ {
    sub(/^_src_path:[[:space:]]*/, ""); gsub(/["'\'']/, ""); print; exit }' "$1/.copier-answers.yml")"
  case "$source" in
    gh:*)
      source="${source#gh:}"
      source="https://github.com/${source#/}"
      source="${source%.git}.git"
      ;;
  esac
  printf '%s\n' "$source"
}

# A bare copy of the template repo at $1 that keeps only vX.Y.Z tags. copier names a template
# version after the nearest tag shaped like one, and the moving `v1` sits on the very release a
# sync targets, so copier read "1" and refused every update as a downgrade from the recorded
# release (canary-worker, each week from 2026-11-02 to 2026-11-23).
template_sync_release_only_copy() { # $1=source URL, $2=destination
  git clone --quiet --bare "$1" "$2" || return 1
  git -C "$2" for-each-ref --format='delete %(refname)' refs/tags |
    { grep -vE ' refs/tags/v[0-9]+\.[0-9]+\.[0-9]+$' || true; } | git -C "$2" update-ref --stdin
}

# copier update against that copy. A URL rewrite set for this one process sends copier's fetch
# there, and a private cache keeps copier from reusing a mirror that still has `v1`. The answers
# file stays as it is, because copier refuses to update a repo with uncommitted changes.
template_sync_update() { # $1=repo dir, $2=target ref
  local source scratch status
  source="$(template_sync_source "$1")"
  scratch="$(mktemp -d)"
  if template_sync_release_only_copy "$source" "$scratch/template.git"; then
    (cd "$1" && export COPIER_CACHE_DIR="$scratch/cache" GIT_CONFIG_COUNT=1 \
      GIT_CONFIG_KEY_0="url.$scratch/template.git.insteadOf" GIT_CONFIG_VALUE_0="$source" &&
      template_sync_copier update --defaults --vcs-ref "$2" --conflict inline) >&2
    status=$?
  else
    echo "could not copy the template from $source" >&2
    status=1
  fi
  rm -rf "$scratch"
  return "$status"
}

# copier leaves each file it could not merge unmerged in git's index, and git refuses to switch
# branches over that, so the sync PR step failed at `git checkout -B` the first time a sync got
# this far (canary-worker, 2026-12-01). Recording the files as they are, markers included, lets
# the PR carry the markers to whoever resolves them.
template_sync_record_unmerged() { # $1=repo dir
  local file
  while IFS= read -r -d '' file; do
    git -C "$1" add -- "$file"
  done < <(git -C "$1" diff --name-only --diff-filter=U -z)
}

template_sync_refresh_lockfiles() { # $1=repo dir
  local changed
  changed="$(git -C "$1" status --porcelain | cut -c4-)"
  if grep -qx 'package.json' <<<"$changed" && [ -f "$1/pnpm-lock.yaml" ] \
    && command -v pnpm >/dev/null; then
    (cd "$1" && pnpm install --lockfile-only --ignore-scripts) >&2
  fi
  if grep -qx 'pyproject.toml' <<<"$changed" && [ -f "$1/uv.lock" ] \
    && command -v uv >/dev/null; then
    (cd "$1" && uv lock) >&2
  fi
}

template_sync_main() {
  local ref="${1:-}" root="${2:-.}"
  if [ -z "$ref" ]; then
    echo 'usage: template-sync.sh <ref> [repo-dir]' >&2
    return 2
  fi
  local recorded
  recorded="$(template_sync_recorded "$root")"
  if [ "$recorded" = "$ref" ]; then
    printf 'current %s\n' "$ref"
    return 0
  fi
  template_sync_update "$root" "$ref" || return 1
  pin_template_commit "$root/.copier-answers.yml" "$ref"
  local conflicts
  conflicts="$(template_sync_conflicts "$root")"
  if [ -n "$conflicts" ]; then
    template_sync_record_unmerged "$root"
    printf 'conflicts %s -> %s: %s\n' "$recorded" "$ref" "$(paste -sd ' ' <<<"$conflicts")"
    return 0
  fi
  template_sync_refresh_lockfiles "$root"
  printf 'updated %s -> %s\n' "$recorded" "$ref"
}

if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
  # shellcheck source=scripts/lib.sh
  . "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
  template_sync_main "$@"
fi
