#!/bin/bash

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

PACKAGE="$1"

if [ -z "$PACKAGE" ]; then
    echo "Usage: $0 <core|client|corp>"
    echo ""
    echo "Scans production and test code and maps dependency/usage connections."
    echo "Output: dependency_graph.json"
    exit 1
fi

cd "$SCRIPT_DIR/../../packages/$PACKAGE"

LOG_FILE="${SCRIPT_DIR}/dependency_scan.log"
OUTPUT_FILE="${SCRIPT_DIR}/dependency_graph.json"

log() {
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] $1"
    echo "$msg" | tee -a "$LOG_FILE"
}

json_escape() {
    local s="$1"
    s="${s//\\/\\\\}"
    s="${s//\"/\\\"}"
    s="${s//$'\n'/\\n}"
    s="${s//$'\r'/\\r}"
    s="${s//$'\t'/\\t}"
    echo -n "$s"
}

log "═══════════════════════════════════════════════════"
log "Dependency Graph Scanner — $PACKAGE"
log "═══════════════════════════════════════════════════"

# ─── Collect ALL .dart files (lib, test, bin) ────────────────────────────────
PROD_FILES=$(find lib -name '*.dart' -type f 2>/dev/null | sort)
TEST_FILES=$(find test -name '*.dart' -type f 2>/dev/null | sort)
BIN_FILES=$(find bin -name '*.dart' -type f 2>/dev/null | sort)

ALL_FILES=$(echo -e "$PROD_FILES\n$TEST_FILES\n$BIN_FILES" | grep -v '^$' | sort -u)

if [ -z "$ALL_FILES" ]; then
    log "No Dart files found."
    exit 1
fi

TOTAL_FILES=$(echo "$ALL_FILES" | wc -l | tr -d ' ')
log "Found $TOTAL_FILES Dart files (lib + test + bin)"

# ─── Build the graph ─────────────────────────────────────────────────────────

declare -A FILE_IMPORTS
declare -A FILE_CLASSES
declare -A FILE_EXPORTS
declare -A FILE_EXPORTS_FROM
declare -A FILE_IMPORTS_FROM

# ─── Helper functions ────────────────────────────────────────────────────────

# Convert package: import to relative path
package_import_to_rel() {
    local imp="$1"
    local rel="${imp#package:*/}"
    echo "$rel"
}

# Check if a relative path maps to a file in our set
file_in_set() {
    local rel="$1"
    # Check if any known file matches
    for known in $ALL_FILES; do
        if [ "$known" = "$rel" ]; then
            echo "true"
            return
        fi
    done
    echo "false"
}

# ─── First pass: collect imports, classes, exports ───────────────────────────

for file in $ALL_FILES; do
    log "Processing: $file"

    # Collect package: imports
    imports=""
    while IFS= read -r line; do
        if echo "$line" | grep -qE "^import\s+package:"; then
            pkg_import=$(echo "$line" | sed -E "s/^import\s+package:([^\s'\"]+).*/\1/")
            rel=$(package_import_to_rel "package:$pkg_import")
            if [ "$(file_in_set "$rel")" = "true" ]; then
                imports="$imports|$rel"
            fi
        fi
    done < "$file"
    FILE_IMPORTS["$file"]="$imports"

    # Collect classes
    classes=""
    while IFS= read -r line; do
        class_name=$(echo "$line" | sed -E 's/.*\sclass\s+(\w+).*/\1/')
        if [ -n "$class_name" ] && [ "$class_name" != "$line" ]; then
            classes="$classes|$class_name"
        fi
    done < <(grep -E '^\s*(abstract )?class\s+\w+' "$file"
