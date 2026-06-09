#!/usr/bin/env bash
# Install KRONOS git hooks for this repository.
# Run once after cloning: bash install-hooks.sh

set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; CYAN='\033[0;36m'; NC='\033[0m'

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null)"
if [ -z "$REPO_ROOT" ]; then
    echo -e "${RED}Error:${NC} must be run from inside a git repository."
    exit 1
fi

HOOKS_SRC="$REPO_ROOT/.githooks"
if [ ! -d "$HOOKS_SRC" ]; then
    echo -e "${RED}Error:${NC} .githooks/ directory not found at $HOOKS_SRC"
    exit 1
fi

echo ""
echo -e "${CYAN}Installing KRONOS git hooks…${NC}"

# Point git at the committed hooks directory
git config core.hooksPath .githooks

# Ensure every hook is executable
chmod +x "$HOOKS_SRC"/*

echo -e "${GREEN}✓${NC} core.hooksPath set to .githooks"
echo -e "${GREEN}✓${NC} Hook files marked executable:"
for f in "$HOOKS_SRC"/*; do
    echo "    $(basename "$f")"
done

echo ""
echo -e "${GREEN}KRONOS hooks installed.${NC}"
echo "  Workflow enforced on every commit: PLAN → CODE → TEST → DOCS → COMMIT"
echo ""
