#!/bin/bash
set -e

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MAX_ATTEMPTS=5
LOG_FILE="${SCRIPT_DIR}/fixes.log"

PACKAGE="$1"
FIX_TARGET="$2"
TARGET_PATH="$3"

if [ -z "$PACKAGE" ] || [ -z "$FIX_TARGET" ]; then
    echo "Usage: $0 <core|client|corp> <prod|test> [path/to/file.dart]"
    echo ""
    echo "  prod   Fix the production code when tests fail"
    echo "  test   Fix the test code when it fails"
    echo "  path   (optional) Target a single file"
    echo ""
    echo "Examples:"
    echo "  $0 core prod"
    echo "  $0 core prod lib/registry/menu.dart"
    echo "  $0 client test"
    exit 1
fi

if [ "$FIX_TARGET" != "prod" ] && [ "$FIX_TARGET" != "test" ]; then
    echo "Invalid target: $FIX_TARGET (use 'prod' or 'test')"
    exit 1
fi

cd "$SCRIPT_DIR/../../packages/$PACKAGE"

log() {
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] $1"
    echo "$msg" | tee -a "$LOG_FILE"
}

test_to_production() {
    local test_file="$1"
    local prod="${test_file/test\//lib/}"
    prod="${prod%_test.dart}.dart"
    echo "$prod"
}

production_to_test() {
    local prod_file="$1"
    local test="${prod_file/lib\//test/}"
    test="${test%.dart}_test.dart"
    echo "$test"
}

collect_test_files() {
    if [ -n "$TARGET_PATH" ]; then
        local TEST_FILE="${TARGET_PATH/lib\//test/}"
        TEST_FILE="${TEST_FILE%.dart}_test.dart"
        echo "$TEST_FILE"
    else
        find test -name '*_test.dart' -type f | sort
    fi
}

run_all_tests() {
    local test_files
    test_files=$(collect_test_files)

    if [ -z "$test_files" ]; then
        echo "No test files found."
        return 0
    fi

    while IFS= read -r test_file; do
        [ -z "$test_file" ] && continue
        echo "  Running: $test_file"

        local test_out
        test_out=$(flutter test "$test_file" 2>&1) || true
        echo "$test_out"

        if echo "$test_out" | grep -qE "Failed to load|Compilation failed|Error:|error:|FAILED"; then
            echo "$test_file" > "$SCRIPT_DIR/.failed_test_$$"
            echo "$test_out" > "$SCRIPT_DIR/.full_output_$$"
            return 1
        fi
    done <<< "$test_files"

    return 0
}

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

# If content is empty or just whitespace, signal it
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
        stripped.startswith('//') or
        stripped.startswith('/*') or
        stripped.startswith('* ') or
        stripped.startswith('part ') or
        stripped.startswith('library ') or
        stripped.startswith('abstract ') or
        stripped.startswith('mixin ') or
        stripped.startswith('final ') or
        stripped.startswith('const ') or
        stripped.startswith('static ') or
        stripped.startswith('assert ') or
        stripped.startswith('return ') or
        stripped.startswith('Future ') or
        stripped.startswith('void ') or
        stripped.startswith('async ') or
        stripped.startswith('await ') or
        stripped.startswith('main(') or
        stripped.startswith('main()')):
        start = i
        break
    if i > 30:
        start = i
        break

content = '\n'.join(lines[start:])

# Final sanity check: if it doesn't look like Dart code at all, signal error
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

    local TARGET_CONTENT
    TARGET_CONTENT=$(cat "$target_file" 2>/dev/null || echo "")

    local CONTEXT_CONTENT=""
    if [ -f "$context_file" ]; then
        CONTEXT_CONTENT=$(cat "$context_file")
    fi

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

    local PROMPT
    PROMPT="You are an expert Dart/Flutter developer. A test file has errors. Fix the ${FIX_TARGET} code in the file below. DO NOT rewrite the tests - keep the same test structure, same test names, same intent. Only change what is necessary to make the tests pass.

CRITICAL RULES:
- Output ONLY the Dart source code. Absolutely no markdown, no code fences, no explanation, no summary, no \"here is the fixed code\" text. Just the raw .dart file content starting with import statements and ending with the last line of code.
- Keep every existing test name, test group, and test body structure. Only fix the broken lines.
- Do NOT modify the ${OTHER_NAME} file.
- ALWAYS use package: imports. NEVER use relative imports.
- Remove duplicate imports.
- The file MUST have a main() function and a group/test structure.

=== ${TARGET_LABEL}: ${target_file} ===
${TARGET_CONTENT}

=== ${CONTEXT_LABEL}: ${context_file} ===
${CONTEXT_CONTENT}

=== TEST ERROR (attempt ${attempt}) ===
${error_output}

=== END ===

Output the complete fixed ${FIX_TARGET} file for ${target_file}:"

    local RESPONSE
    RESPONSE=$(curl -s "$OLLAMA_URL" \
        -H "Content-Type: application/json" \
        -d "{
            \"model\": \"${MODEL}\",
            \"messages\": [
                {\"role\": \"system\", \"content\": \"You are an expert Dart/Flutter developer. You output ONLY raw Dart source code. No markdown, no code fences, no explanation, no summary. Just the .dart file content. The file MUST contain a main() function.\"},
                {\"role\": \"user\", \"content\": \"$(echo "$PROMPT" | sed 's/"/\\"/g' | tr '\n' ' ')\"}
            ],
            \"temperature\": 0.1,
            \"max_tokens\": 8192
        }")

    local FIXED_CODE
    FIXED_CODE=$(echo "$RESPONSE" | python3 "$EXTRACT_SCRIPT" 2>/dev/null)

    # Check if extraction failed
    if [ "$FIXED_CODE" = "PARSE_ERROR" ] || [ -z "$FIXED_CODE" ]; then
        echo ""
        return 1
    fi

    # Validate: check the code at least looks like Dart (has import or void or main)
    if ! echo "$FIXED_CODE" | grep -qE "import |void |main\(|class "; then
        echo ""
        return 1
    fi

    echo "$FIXED_CODE"
    return 0
}

# ─── Main ────────────────────────────────────────────────────────────────────
log "═══════════════════════════════════════════════════"
log "Fix session: $PACKAGE | Target: $FIX_TARGET"
[ -n "$TARGET_PATH" ] && log "File: $TARGET_PATH"
log "Model: $MODEL | Max attempts: $MAX_ATTEMPTS"
log "═══════════════════════════════════════════════════"

TEST_FILES=$(collect_test_files)
if [ -z "$TEST_FILES" ]; then
    log "No test files found. Nothing to do."
    exit 0
fi

echo ""
echo "Test files found ($(echo "$TEST_FILES" | wc -l | tr -d ' '):"
echo "$TEST_FILES"
echo ""

for ATTEMPT in $(seq 1 $MAX_ATTEMPTS); do
    echo ""
    log "─── Attempt $ATTEMPT / $MAX_ATTEMPTS ───"
    echo "Running tests (attempt $ATTEMPT)..."

    run_all_tests || true

    FAILED_TEST=$(cat "$SCRIPT_DIR/.failed_test_$$" 2>/dev/null || echo "")
    FULL_OUTPUT=$(cat "$SCRIPT_DIR/.full_output_$$" 2>/dev/null || echo "")
    rm -f "$SCRIPT_DIR/.failed_test_$$" "$SCRIPT_DIR/.full_output_$$"

    if [ -z "$FAILED_TEST" ]; then
        log "✓ All tests passed on attempt $ATTEMPT"
        echo ""
        echo "✓ All tests passed!"
        break
    fi

    log "✗ Test failed: $FAILED_TEST"
    log "Full output:"
    log "$FULL_OUTPUT"

    if [ -n "$TARGET_PATH" ]; then
        if [ "$FIX_TARGET" == "prod" ]; then
            TARGET_FILE="$TARGET_PATH"
            CONTEXT_FILE=$(production_to_test "$TARGET_PATH")
        else
            TARGET_FILE=$(production_to_test "$TARGET_PATH")
            CONTEXT_FILE="$TARGET_PATH"
        fi
    else
        if [ "$FIX_TARGET" == "prod" ]; then
            TARGET_FILE=$(test_to_production "$FAILED_TEST")
            CONTEXT_FILE="$FAILED_TEST"
        else
            TARGET_FILE="$FAILED_TEST"
            CONTEXT_FILE=$(test_to_production "$FAILED_TEST")
        fi
    fi

    if [ ! -f "$TARGET_FILE" ]; then
        log "Target file not found: $TARGET_FILE. Aborting."
        break
    fi

    log "Failing test:  $FAILED_TEST"
    log "Fixing:        $TARGET_FILE"
    log "Context:       $CONTEXT_FILE"
    log "Requesting fix from $MODEL..."

    FIXED_CODE=$(request_fix "$TARGET_FILE" "$CONTEXT_FILE" "$FULL_OUTPUT" "$ATTEMPT")
    local fix_exit=$?

    if [ -z "$FIXED_CODE" ] || [ "$FIXED_CODE" = "PARSE_ERROR" ] || [ $fix_exit -ne 0 ]; then
        log "✗ No valid fix returned from model on attempt $ATTEMPT. Skipping this test file and continuing to next test..."
        # Restore the original file so flutter test doesn't keep failing with the same error
        # Actually we can't easily restore, but we move on
        break
    fi

    echo "$FIXED_CODE" > "$TARGET_FILE"
    log "✓ Fix applied to: $TARGET_FILE"

    if [ "$ATTEMPT" -eq "$MAX_ATTEMPTS" ]; then
        log "Max attempts reached. Final test run..."
        run_all_tests || true
        FAILED_TEST=$(cat "$SCRIPT_DIR/.failed_test_$$" 2>/dev/null || echo "")
        rm -f "$SCRIPT_DIR/.failed_test_$$"
        if [ -z "$FAILED_TEST" ]; then
            log "✓ All tests passed after final fix"
        else
            log "✗ Tests still failing after $MAX_ATTEMPTS attempts"
        fi
    fi
done

# Cleanup
rm -f "$EXTRACT_SCRIPT"

log "═══════════════════════════════════════════════════"
log "Fix session ended"
log "═══════════════════════════════════════════════════"
