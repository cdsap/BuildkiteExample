#!/usr/bin/env bash
set -euo pipefail

if [[ -f "${ARTIFACT_CACHE_CLI_PATH}" ]]; then
  exit 0
fi

URL="https://repo1.maven.org/maven2/com/gradle/develocity-artifact-cache-cli/${ARTIFACT_CACHE_CLI_VERSION}/${ARTIFACT_CACHE_CLI_JAR}"

echo "--- :arrow_down: Downloading Develocity Artifact Cache CLI ${ARTIFACT_CACHE_CLI_VERSION}"
curl -fL --retry 3 --retry-delay 2 -o "${ARTIFACT_CACHE_CLI_PATH}" "${URL}"
