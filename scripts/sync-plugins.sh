#!/usr/bin/env bash
# Installs every marketplace/plugin listed in .claude/settings.json that is missing on this machine. Safe to re-run.
set -u
cd "$(dirname "$0")/.."
jq -r '.extraKnownMarketplaces|to_entries[]|"\(.key) \(.value.source.repo)"' .claude/settings.json |
  while read -r name repo; do claude plugin marketplace add "$repo" >/dev/null 2>&1 || true; done
jq -r '.enabledPlugins|keys[]' .claude/settings.json |
  while read -r p; do claude plugin install "$p" 2>&1 | tail -1; done
