#!/bin/bash

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

PACKAGE="$1"
FIX_TARGET="${2:-test}"

if [ -z "$PACKAGE" ]; then
    echo "Usage: $0 <core|client|corp> [prod|test]"
    echo ""
    echo "  prod   Fix production code when tests fail"
    echo "  test   Fix test code when tests fail (default)"
    echo ""
    echo "Scans all test files, retries with LLM fixes, logs failures to errors.json"
    exit 1
fi

cd "$SCRIPT_DIR/../../packages/$PACKAGE"

LOG_FILE="${SCRIPT_DIR}/errors.log"
BACKUP_DIR="${SCRIPT_DIR}/.backups_$$"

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

MAX_RETRIES=5

# ─── Gather global context (once) ────────────────────────────────────────────
FLUTTER_VERSION=$(flutter --version 2>&1 | head -1)
ANALYSIS_OPTIONS=$(cat .analysis_options.yaml 2>/dev/null || echo "No analysis_options.yaml found")
PROJECT_DIR_STRUCTURE=$(find . -maxdepth 4 -type f \( -name "*.dart" \) | grep -E "(lib|test)/" | head -30 | sort)

# Write the Python extraction script to a temp file to avoid bash quoting issues
EXTRACT_SCRIPT="$SCRIPT_DIR/.extract_fix_$$"
cat > "$EXTRACT_SCRIPT" << 'PYEOF'
import sys, json

response_text = sys.stdin.read()
try:
    data = json.loads(response_text)
    content = data['choices'][0]['message']['content']
except Exception:
    print("PARSE_ERROR", end="")
    sys.exit(0)

content = content.strip()
if not content:
    print("PARSE_ERROR", end="")
    sys.exit(0)

# Remove markdown code fences
if '`' in content:
    parts = content.split('`')
    cleaned_parts = []
    in_fence = False
    for part in parts:
        if part.strip().startswith('dart') or part.strip() == '':
            if not in_fence:
                in_fence = True
                continue
            else:
                in_fence = False
                continue
        cleaned_parts.append(part)
    content = ''.join(cleaned_parts)

# Strip preamble text - find first line that looks like Dart code
lines = content.split('\n')
start = 0
for i, line in enumerate(lines):
    stripped = line.strip()
    if (stripped.startswith('import ') or
        stripped.startswith('void ') or
        stripped.startswith('class ') or
        stripped.startswith('extension ') or
        stripped.startswith('enum ') or
        stripped.startswith('typedef ') or
        stripped.startswith('main(') or
        stripped.startswith('main()')):
        start = i
        break
    if stripped.startswith('//') or stripped.startswith('/*') or stripped.startswith('* ') or \
       stripped.startswith('part ') or stripped.startswith('library ') or \
       stripped.startswith('abstract ') or stripped.startswith('mixin ') or \
       stripped.startswith('final ') or stripped.startswith('const ') or \
       stripped.startswith('static ') or stripped.startswith('assert ') or \
       stripped.startswith('return ') or stripped.startswith('Future ') or \
       stripped.startswith('async ') or stripped.startswith('await '):
        start = i
        break
    if i > 30:
        start = i
        break

content = '\n'.join(lines[start:])

content_stripped = content.strip()
if not content_stripped or len(content_stripped) < 10:
    print("PARSE_ERROR", end="")
else:
    print(content, end='')
PYEOF

request_fix() {
    local target_file="$1"
    local context_file="$2"
    local error_output="$3"
    local attempt="$4"

    local TARGET_LABEL
    local CONTEXT_LABEL
    local OTHER_NAME

    if [ "$FIX_TARGET" == "prod" ]; then
        TARGET_LABEL="PRODUCTION CODE (fix this file)"
        CONTEXT_LABEL="TEST FILE (do NOT modify this)"
        OTHER_NAME="test"
    else
        TARGET_LABEL="TEST CODE (fix this file)"
        CONTEXT_LABEL="PRODUCTION CODE (do NOT modify this)"
        OTHER_NAME="production"
    fi

    local TARGET_CONTENT
    TARGET_CONTENT=$(cat "$target_file" 2>/dev/null || echo "FILE NOT FOUND: $target_file")

    local CONTEXT_CONTENT=""
    if [ -f "$context_file" ]; then
        CONTEXT_CONTENT=$(cat "$context_file")
    else
        CONTEXT_CONTENT="CONTEXT FILE NOT FOUND: $context_file"
    fi

    # Gather additional context
    local test_dir
    test_dir=$(dirname "$target_file")
    local local_files
    if [ -d "$test_dir" ]; then
        local_files=$(find "$test_dir" -name "*.dart" -type f | sort | head -20)
    else
        local_files="Directory not found: $test_dir"
    fi

    # Gather previous attempts: each has the error AND the fix that was applied
    local prev_attempts=""
    local attempt_dir="$SCRIPT_DIR/.attempts_${attempt}"
    mkdir -p "$attempt_dir"
    for prev_attempt in $(seq 1 $((attempt - 1))); do
        local prev_error_file="$attempt_dir/$prev_attempt.error"
        local prev_fix_file="$attempt_dir/$prev_attempt.fix"
        if [ -f "$prev_error_file" ] && [ -f "$prev_fix_file" ]; then
            prev_attempts+="--- Attempt $prev_attempt ---"$'\n'
            prev_attempts+="ERROR: $(cat "$prev_error_file")"$'\n'
            prev_attempts+="FIX APPLIED: $(cat "$prev_fix_file")"$'\n'
            prev_attempts+=$'\n'
        fi
    done

    # Save current error for next attempt
    echo "$error_output" > "$attempt_dir/${attempt}.error"

    # Determine error type
    local error_type="unknown"
    if echo "$error_output" | grep -qE "Failed to load|Compilation failed|compile.*error|Missing.*definition"; then
        error_type="compilation"
    elif echo "$error_output" | grep -qE "Expected:|Actual:|Test failed|Expected.*but got"; then
        error_type="assertion"
    elif echo "$error_output" | grep -qE "NoSuchMethodError|NullCheck|TypeError|Exception"; then
        error_type="runtime"
    fi

    local PROMPT
    PROMPT="You are an expert Dart/Flutter developer. A test file has errors. Fix the ${FIX_TARGET} code in the file below.

CRITICAL RULES:
- Output ONLY the Dart source code. Absolutely no markdown, no code fences, no explanation, no summary.
- Keep the same test structure, same test names, same intent. Only fix the broken lines.
- Do NOT modify the ${OTHER_NAME} file.
- ALWAYS use package: imports. NEVER use relative imports.
- Remove duplicate imports.
- The file MUST have a main() function.
- Use the correct Flutter/Dart APIs for this version.
- Consider the project's analysis_options rules.

=== FLUTTER VERSION ===
${FLUTTER_VERSION}

=== ANALYSIS OPTIONS ===
${ANALYSIS_OPTIONS}

=== DEPENDENCIES (pubspec.yaml) ===
$(cat pubspec.yaml 2>/dev/null || echo "No pubspec.yaml found")

=== PROJECT STRUCTURE (first 30 dart files) ===
${PROJECT_DIR_STRUCTURE}

=== LOCAL FILES (near target) ===
${local_files}

=== TARGET: ${TARGET_LABEL} (${target_file}) ===
${TARGET_CONTENT}

=== CONTEXT: ${CONTEXT_LABEL} (${context_file}) ===
${CONTEXT_CONTENT}

=== ERROR TYPE ===
${error_type}

=== ERROR (attempt ${attempt}) ===
${error_output}

=== PREVIOUS ATTEMPTS (what you did and what happened) ===
${prev_attempts:-none}

On previous attempts, you applied fixes that did not resolve the issue.
Study the previous errors and fixes carefully. Do NOT repeat the same changes.
Try a different approach.

=== END ===

Output the complete fixed ${FIX_TARGET} file for ${target_file}:"

    local RESPONSE
    RESPONSE=$(curl -s "$OLLAMA_URL" \
        -H "Content-Type: application/json" \
        -d "{
            \"model\": \"${MODEL}\",
            \"messages\": [
                {\"role\": \"system\", \"content\": \"You are an expert Dart/Flutter developer. You output ONLY raw Dart source code. No markdown, no code fences, no explanation. The file MUST contain a main() function. Consider the Flutter version, dependencies, and analysis options provided. Learn from previous failed attempts — do not repeat the same fixes.\"},
                {\"role\": \"user\", \"content\": \"$(echo "$PROMPT" | sed 's/"/\\"/g' | tr '\n' ' ')\"}
            ],
            \"temperature\": 0.1,
            \"max_tokens\": 8192
        }")

    local FIXED_CODE
    FIXED_CODE=$(echo "$RESPONSE" | python3 "$EXTRACT_SCRIPT" 2>/dev/null)

    if [ "$FIXED_CODE" = "PARSE_ERROR" ] || [ -z "$FIXED_CODE" ]; then
        return 1
    fi

    if ! echo "$FIXED_CODE" | grep -qE "import |void |main\(|class "; then
        return 1
    fi

    # Save the fix that was applied for next attempt
    echo "$FIXED_CODE" > "$attempt_dir/${attempt}.fix"

    echo "$FIXED_CODE"
    return 0
}

# ─── Collect all test files ──────────────────────────────────────────────────
TEST_FILES=$(find test -name '*_test.dart' -type f | sort)
if [ -z "$TEST_FILES" ]; then
    log "No test files found."
    exit 0
fi

TOTAL=$(echo "$TEST_FILES" | wc -l | tr -d ' ')
PASSED=0
FAILED=0

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo ""
echo "============================================"
echo "  Test Error Scanner — $PACKAGE"
echo "  Target: $FIX_TARGET | Total files: $TOTAL | Max retries: $MAX_RETRIES"
echo "============================================"
echo ""

# Clear temp file
rm -f "$SCRIPT_DIR/.errors_jsonl_tmp"

echo "$TEST_FILES" | while IFS= read -r test_file; do
    [ -z "$test_file" ] && continue

    echo "────────────────────────────────────────────"
    echo "File: $test_file"
    echo "────────────────────────────────────────────"

    # Backup original file
    backup_rel=$(echo "$test_file" | tr '/' '_')
    cp "$test_file" "$BACKUP_DIR/$backup_rel"

    test_fixed=false

    for attempt in $(seq 1 $MAX_RETRIES); do
        echo -n "  Try $attempt/$MAX_RETRIES ... "

        test_out=$(flutter test "$test_file" 2>&1) || true
        echo "$test_out" | head -20

        if echo "$test_out" | grep -qE "Failed to load|Compilation failed|Error:|error:|FAILED|Some tests failed"; then
            echo "FAIL"

            error_msg=$(echo "$test_out" | grep -E "Failed to load|Compilation failed|Error:" | head -5 | tr '\n' ' ' | sed 's/  */ /g')

            log "✗ $test_file — try $attempt/$MAX_RETRIES: $error_msg"

            # Determine target and context files
            if [ "$FIX_TARGET" == "prod" ]; then
                TARGET_FILE=$(echo "$test_file" | sed 's|^test/|lib/|' | sed 's/_test\.dart$/.dart/')
                CONTEXT_FILE="$test_file"
            else
                TARGET_FILE="$test_file"
                CONTEXT_FILE=$(echo "$test_file" | sed 's|^test/|lib/|' | sed 's/_test\.dart$/.dart/')
            fi

            # First failure: log to JSON and request LLM fix
            if [ "$attempt" -eq 1 ]; then
                full_output=$(echo "$test_out" | head -200)

                cat >> "$SCRIPT_DIR/.errors_jsonl_tmp" << JSONEOF
{"file":"$(json_escape "$test_file")","error":"$(json_escape "$error_msg")","output":"$(json_escape "$full_output")"}
JSONEOF

                log "  Requesting fix from $MODEL..."
                FIXED_CODE=$(request_fix "$TARGET_FILE" "$CONTEXT_FILE" "$test_out" "$attempt")

                if [ -n "$FIXED_CODE" ] && [ "$FIXED_CODE" != "PARSE_ERROR" ]; then
                    log "  ✓ Fix applied to $TARGET_FILE"
                    echo "$FIXED_CODE" > "$TARGET_FILE"
                else
                    log "  ✗ LLM could not produce a valid fix"
                fi
            fi

        else
            echo "PASS"
            test_fixed=true
            log "✓ $test_file — passed on try $attempt"
            break
        fi
    done

    if [ "$test_fixed" = true ]; then
        PASSED=$((PASSED + 1))
        log "✓ $test_file — ultimately passed"
    else
        FAILED=$((FAILED + 1))
        log "✗ $test_file — could not be fixed after $MAX_RETRIES attempts. Restoring original."

        # Restore original file
        if [ -f "$BACKUP_DIR/$backup_rel" ]; then
            cp "$BACKUP_DIR/$backup_rel" "$test_file"
            log "  Restored $test_file from backup"
        fi

        # Update error log with final state
        error_msg="Failed after $MAX_RETRIES attempts. LLM could not fix."
        cat >> "$SCRIPT_DIR/.errors_jsonl_tmp" << JSONEOF
{"file":"$(json_escape "$test_file")","error":"$(json_escape "$error_msg")","output":"Max retries exhausted."}
JSONEOF
    fi

    echo ""
done

# Build final JSON array
ERRORS_FILE="${SCRIPT_DIR}/errors.json"

echo "[" > "$ERRORS_FILE"
first=true
if [ -f "$SCRIPT_DIR/.errors_jsonl_tmp" ]; then
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        if [ "$first" = true ]; then
            first=false
        else
            echo "," >> "$ERRORS_FILE"
        fi
        echo "  $line" >> "$ERRORS_FILE"
    done < "$SCRIPT_DIR/.errors_jsonl_tmp"
fi
echo "" >> "$ERRORS_FILE"
echo "]" >> "$ERRORS_FILE"

# Count actual entries
if [ -f "$SCRIPT_DIR/.errors_jsonl_tmp" ]; then
    FAILED=$(wc -l < "$SCRIPT_DIR/.errors_jsonl_tmp" | tr -d ' ')
    rm -f "$SCRIPT_DIR/.errors_jsonl_tmp"
fi
PASSED=$((TOTAL - FAILED))

# Cleanup
rm -rf "$BACKUP_DIR"
rm -f "$EXTRACT_SCRIPT"

echo "============================================"
echo "  Results"
echo "============================================"
echo "  Total:   $TOTAL"
echo "  Passed:  $PASSED"
echo "  Failed:  $FAILED"
echo "============================================"
echo ""
echo "Errors saved to: $ERRORS_FILE"
echo ""

log "═══════════════════════════════════════════════════"
log "Scan complete: $PACKAGE — $TOTAL total, $PASSED passed, $FAILED failed"
log "Target: $FIX_TARGET"
log "Results: $ERRORS_FILE"
log "═══════════════════════════════════════════════════"
