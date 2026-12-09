#!/bin/bash
# Copyright 2025-2026 Jason Allred. All rights reserved.
# sync_public_benchmarks.sh [v1.1]
# Purpose: Sync the Class-1 public benchmarks showcase HTML & nav component to public airlock.
# [FEAT-637 / Story 117.21] Runtime JSON data remains single-home under Portfolio_Dev/field_notes/data/.

set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INTERNAL_HTML="$REPO_ROOT/Portfolio_Dev/field_notes/public_benchmarks.html"
PUBLIC_HTML="$REPO_ROOT/www_deploy/public_benchmarks.html"

echo "[1/2] Copying Public Benchmarks Page & Assets..."
cp "$INTERNAL_HTML" "$PUBLIC_HTML"
cp "$REPO_ROOT/Portfolio_Dev/field_notes/mission-control.js" "$REPO_ROOT/www_deploy/mission-control.js"

echo "[2/2] Public Benchmarks Showcase Synced (Class-1 Airlock; zero data/ mirror)."
