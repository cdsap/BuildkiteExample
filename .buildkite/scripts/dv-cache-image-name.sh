#!/usr/bin/env bash
# Derives DV_CACHE_IMAGE_NAME (primary) and DV_CACHE_IMAGE_NAME_FALLBACK
# from BuildKite env. Intended to be sourced, not executed.
#
# Scheme:
#   PR build:         <pipeline>/pr-<number>   fallback: <pipeline>/<base-branch>
#   Branch build:     <pipeline>/<branch>      fallback: <pipeline>/<default-branch>
#
# Rationale: feature branches and PRs warm-start from their parent branch's
# cache on the first run, then converge to their own image.

set -euo pipefail

: "${BUILDKITE_PIPELINE_SLUG:?BUILDKITE_PIPELINE_SLUG missing}"
: "${BUILDKITE_BRANCH:?BUILDKITE_BRANCH missing}"

# Sanitise: slashes and other separators are legal in branch names but
# cleaner to normalise for cache image names.
_sanitise() { printf '%s' "$1" | tr '/' '-' | tr -c 'A-Za-z0-9._-' '-'; }

DEFAULT_BRANCH="${BUILDKITE_PIPELINE_DEFAULT_BRANCH:-main}"

if [[ "${BUILDKITE_PULL_REQUEST:-false}" != "false" ]]; then
  BASE="${BUILDKITE_PULL_REQUEST_BASE_BRANCH:-$DEFAULT_BRANCH}"
  export DV_CACHE_IMAGE_NAME="${BUILDKITE_PIPELINE_SLUG}/pr-${BUILDKITE_PULL_REQUEST}"
  export DV_CACHE_IMAGE_NAME_FALLBACK="${BUILDKITE_PIPELINE_SLUG}/$(_sanitise "${BASE}")"
else
  export DV_CACHE_IMAGE_NAME="${BUILDKITE_PIPELINE_SLUG}/$(_sanitise "${BUILDKITE_BRANCH}")"
  export DV_CACHE_IMAGE_NAME_FALLBACK="${BUILDKITE_PIPELINE_SLUG}/$(_sanitise "${DEFAULT_BRANCH}")"
fi
