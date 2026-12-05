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

# ─── Logging ─────────────────────────────────────────────────────────────────
log() {
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] $1"
    echo "$msg" | tee -a "$LOG_FILE"
}

# ─── Path mapping helpers ────────────────────────────────────────────────────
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

# ─── Run tests (all or single file) ──────────────────────────────────────────
run_tests() {
    if [ -n "$TARGET_PATH" ]; then
        local TEST_FILE="${TARGET_PATH/lib\//test/}"
        TEST_FILE="${TEST_FILE%.dart}_test.dart"
        flutter test "$TEST_FILE" 2>&1
    else
        flutter test 2>&1
    fi
}

# ─── Ask Ollama to fix ───────────────────────────────────────────────────────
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
    PROMPT="You are an expert Dart/Flutter developer. A test is failing. Fix the ${FIX_TARGET} code to make the test pass.

Rules:
- Output ONLY the complete fixed ${FIX_TARGET} file. No markdown fences, no explanation.
- Do NOT modify the ${OTHER_NAME} file.
- Keep the public API unchanged unless the test explicitly expects a change.
- The output must compile with zero errors.
- ALWAYS use package: imports. NEVER use relative imports.

=== ${TARGET_LABEL}: ${target_file} ===
${TARGET_CONTENT}

=== ${CONTEXT_LABEL}: ${context_file} ===
${CONTEXT_CONTENT}

=== TEST ERROR (attempt ${attempt}) ===
${error_output}

=== END ===

Write the complete fixed ${FIX_TARGET} file for ${target_file}:"

    local RESPONSE
    RESPONSE=$(curl -s "$OLLAMA_URL" \
        -H "Content-Type: application/json" \
        -d "{
            \"model\": \"${MODEL}\",
            \"messages\": [
                {\"role\": \"system\", \"content\": \"You are an expert Dart/Flutter developer. You output ONLY valid Dart code. No markdown, no code fences, no explanation.\"},
                {\"role\": \"user\", \"content\": \"$(echo "$PROMPT" | sed 's/"/\\"/g' | tr '\n' ' ')\"}
            ],
            \"temperature\": 0.1,
            \"max_tokens\": 8192
        }")

    local FIXED_CODE
    FIXED_CODE=$(echo "$RESPONSE" | python3 -c "import sys,json; print(json.load(sys.stdin)['choices'][0]['message']['content'])" 2>/dev/null)
    FIXED_CODE=$(echo "$FIXED_CODE" | sed '/^```/d')

    echo "$FIXED_CODE"
}

# ─── Main loop ───────────────────────────────────────────────────────────────
log "═══════════════════════════════════════════════════"
log "Fix session: $PACKAGE | Target: $FIX_TARGET"
[ -n "$TARGET_PATH" ] && log "File: $TARGET_PATH"
log "Model: $MODEL | Max attempts: $MAX_ATTEMPTS"
log "═══════════════════════════════════════════════════"

for ATTEMPT in $(seq 1 $MAX_ATTEMPTS); do
    echo ""
    log "─── Attempt $ATTEMPT / $MAX_ATTEMPTS ───"
    echo "Running tests (attempt $ATTEMPT)..."

    TEST_OUTPUT=$(run_tests) || true
    TEST_EXIT=$?

    if [ $TEST_EXIT -eq 0 ]; then
        log "✓ All tests passed on attempt $ATTEMPT"
        echo ""
        echo "✓ All tests passed!"
        break
    fi

    # Extract the error
    ERROR=$(echo "$TEST_OUTPUT" | grep -B 2 -A 10 "Error:" | head -40)
    if [ -z "$ERROR" ]; then
        ERROR=$(echo "$TEST_OUTPUT" | grep -B 2 -A 5 "error:" | head -40)
    fi
    if [ -z "$ERROR" ]; then
        ERROR=$(echo "$TEST_OUTPUT" | tail -20)
    fi

    log "✗ Test failed. Error:"
    log "$ERROR"

    # Determine target and context files
    if [ -n "$TARGET_PATH" ]; then
        if [ "$FIX_TARGET" == "prod" ]; then
            TARGET_FILE="$TARGET_PATH"
            CONTEXT_FILE=$(production_to_test "$TARGET_PATH")
        else
            TARGET_FILE=$(production_to_test "$TARGET_PATH")
            CONTEXT_FILE="$TARGET_PATH"
        fi
        FAILED_TEST=$(production_to_test "$TARGET_PATH")
    else
        FAILED_TEST=$(echo "$TEST_OUTPUT" | grep -oP 'test/.*?_test\.dart' | head -1)
        if [ -z "$FAILED_TEST" ]; then
            log "Could not identify failing test file. Aborting."
            break
        fi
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

    FIXED_CODE=$(request_fix "$TARGET_FILE" "$CONTEXT_FILE" "$ERROR" "$ATTEMPT")

    if [ -z "$FIXED_CODE" ] || [ "$FIXED_CODE" == "null" ]; then
        log "✗ No fix returned from model. Aborting."
        break
    fi

    echo "$FIXED_CODE" > "$TARGET_FILE"
    log "✓ Fix applied to: $TARGET_FILE"

    if [ "$ATTEMPT" -eq "$MAX_ATTEMPTS" ]; then
        log "Max attempts reached. Final test run..."
        TEST_OUTPUT=$(run_tests) || true
        if [ $? -eq 0 ]; then
            log "✓ All tests passed after final fix"
        else
            log "✗ Tests still failing after $MAX_ATTEMPTS attempts"
        fi
    fi
done

log "═══════════════════════════════════════════════════"
log "Fix session ended"
log "═══════════════════════════════════════════════════"
