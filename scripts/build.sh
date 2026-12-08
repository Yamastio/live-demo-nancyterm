#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
git submodule update --init --recursive
args=(--minify --panicOnWarning)
# Cloudflare preview builds should link to their own deployment URL.
if [[ "${CF_PAGES:-}" == "1" && "${CF_PAGES_BRANCH:-main}" != "main" && -n "${CF_PAGES_URL:-}" ]]; then
    args+=(--baseURL "${CF_PAGES_URL%/}/")
fi
hugo "${args[@]}"
