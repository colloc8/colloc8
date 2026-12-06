#!/bin/bash

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

PACKAGE="$1"
TARGET_FILE="$2"

if [ -z "$PACKAGE" ] || [ -z "$TARGET_FILE" ]; then
    echo "Usage: $0 <core|client|corp> <path/to/file.dart>"
    echo ""
    echo "TDD Enforcer: writes tests FIRST, then code."
    echo ""
    echo "Example:"
    echo "  $0 core lib/core/apps/ai/app/ai.dart"
    echo ""
    echo "This script will:"
    echo "  1. Find the existing test file (or create one)"
    echo "  2. Walk you through writing failing tests"
    echo "  3. Refuse to let you write code until tests exist and fail"
    exit 1
fi

cd "$SCRIPT_DIR/../../packages/$PACKAGE"

# ─── Helpers ─────────────────────────────────────────────────────────────────
read_with_prompt() {
    local prompt="$1"
    local var_name="$2"
    local default="${3:-}"
    local input

    echo ""
    echo "$prompt"
    if [ -n "$default" ]; then
        echo -n "  [$default] > "
    else
        echo -n "  > "
    fi
    read -r input

    if [ -z "$input" ] && [ -n "$default" ]; then
        input="$default"
    fi

    eval "$var_name='$input'"
}

read_yes_no() {
    local prompt="$1"
    local default="${2:-n}"
    local input

    echo ""
    echo "$prompt"
    echo -n "  [Y/n] > "
    read -r input

    if [ -z "$input" ]; then
        input="$default"
    fi

    input=$(echo "$input" | tr '[:upper:]' '[:lower:]')
    [[ "$input" == "y" || "$input" == "yes" || "$input" == "" ]]
}

# ─── Step 1: Understand the production file ──────────────────────────────────
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                   TDD ENFORCER                           ║"
echo "║  Write tests FIRST. Then write code.                     ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

PROD_FILE="$TARGET_FILE"

if [ ! -f "$PROD_FILE" ]; then
    echo "ERROR: Production file not found: $PROD_FILE"
    exit 1
fi

echo "Production file: $PROD_FILE"
echo ""

# ─── Step 2: Find or create the test file ────────────────────────────────────
TEST_FILE="${PROD_FILE/lib\//test/}"
TEST_FILE="${TEST_FILE%.dart}_test.dart"

if [ -f "$TEST_FILE" ]; then
    echo "Existing test file found: $TEST_FILE"
    read_with_prompt "Do you want to ADD new tests or REPLACE all tests?" "action" "add"
else
    echo "No test file found. Creating: $TEST_FILE"
    mkdir -p "$(dirname "$TEST_FILE")"
    action="add"
fi

# ─── Step 3: Analyze the production code ─────────────────────────────────────
echo ""
echo "────────────────────────────────────────────"
echo "ANALYZING: $PROD_FILE"
echo "────────────────────────────────────────────"

# Extract public API: class names, public methods, constructors
echo ""
echo "Public API detected:"
echo ""

# Find classes
classes=$(grep -E '^\s*(abstract )?class\s+\w+' "$PROD_FILE" 2>/dev/null || true)
if [ -n "$classes" ]; then
    echo "  Classes:"
    echo "$classes" | while read -r line; do
        class_name=$(echo "$line" | sed -E 's/.*class\s+(\w+).*/\1/')
        echo "    - $class_name"
    done
fi

# Find top-level functions
functions=$(grep -E '^\s+(Future<|void|String|int|bool|List|Map|Set|dynamic|\w+)\s+\w+\(' "$PROD_FILE" 2>/dev/null || true)
if [ -n "$functions" ]; then
    echo "  Top-level functions:"
    echo "$functions" | head -10 | while read -r line; do
        func_name=$(echo "$line" | sed -E 's/.*\s+(\w+)\s*\(.*/\1/')
        echo "    - $func_name()"
    done
fi

# Find constructors
constructors=$(grep -E '^\s+\w+\.\w+\(' "$PROD_FILE" 2>/dev/null || true)
if [ -n "$constructors" ]; then
    echo "  Named constructors:"
    echo "$constructors" | head -5 | while read -r line; do
        echo "    - $line"
    done
fi

# Find key dependencies (imports)
echo ""
echo "  Dependencies (imports):"
grep -E "^import\s" "$PROD_FILE" 2>/dev/null | head -10 | while read -r line; do
    echo "    $line"
done

echo ""

# ─── Step 4: Brainstorm test cases ───────────────────────────────────────────
echo "────────────────────────────────────────────"
echo "STEP 1: WHAT SHOULD THIS CODE DO?"
echo "────────────────────────────────────────────"

echo ""
echo "Think about the behavior before writing any code."
echo "For each test case, describe:"
echo "  - What the input is"
echo "  - What the expected behavior/result is"
echo ""

test_cases=()
test_descriptions=()
case_num=1

while true; do
    read_with_prompt "Test case #${case_num}: What should happen? (e.g., 'when user taps submit, show loading spinner')" "case_input"
    if [ -z "$case_input" ]; then
        break
    fi

    test_cases+=("$case_input")
    echo "  ✓ Recorded: $case_input"
    case_num=$((case_num + 1))
done

if [ ${#test_cases[@]} -eq 0 ]; then
    echo ""
    echo "No test cases added. Nothing to do."
    exit 0
fi

echo ""
echo "────────────────────────────────────────────"
echo "REVIEW: ${#test_cases[@]} test case(s) recorded"
echo "────────────────────────────────────────────"
for i in "${!test_cases[@]}"; do
    echo "  $((i + 1)). ${test_cases[$i]}"
done
echo ""

# ─── Step 5: Write the tests ─────────────────────────────────────────────────
echo "────────────────────────────────────────────"
echo "STEP 2: WRITE THE TESTS (FAILING FIRST)"
echo "────────────────────────────────────────────"
echo ""
echo "You must write tests that FAIL before writing production code."
echo ""

# Build or update the test file
if [ "$action" = "replace" ] || [ ! -f "$TEST_FILE" ]; then
    # Start fresh
    class_name=$(grep -E '^\s*(abstract )?class\s+(\w+)' "$PROD_FILE" 2>/dev/null | head -1 | sed -E 's/.*class\s+(\w+).*/\1/')
    if [ -z "$class_name" ]; then
        class_name="Example"
    fi

    cat > "$TEST_FILE" << 'HEADER'
import 'package:flutter_test/flutter_test.dart';

// TODO: import the production module

void main() {
  // TODO: write your tests below
}
HEADER

    echo "Created: $TEST_FILE"
else
    echo "Updating existing: $TEST_FILE"
fi

echo ""
echo "Now write each test. For each one, I'll ask you:"
echo ""

for i in "${!test_cases[@]}"; do
    tc="${test_cases[$i]}"
    echo "────────────────────────────────────────────"
    echo "Writing test $((i + 1))/${#test_cases[@]}:"
    echo "  '$tc'"
    echo "────────────────────────────────────────────"
    echo ""

    # Ask for test name
    read_with_prompt "  Test name (kebab-case, e.g., 'when-user-taps-submit-shows-spinner')" "test_name" "$(echo "$tc" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')"

    # Ask for setup
    read_with_prompt "  What needs to be set up? (e.g., 'create a mock client, pump the widget')" "test_setup"

    # Ask for action
    read_with_prompt "  What action happens? (e.g., 'tap the submit button')" "test_action"

    # Ask for expectation
    read_with_prompt "  What do you expect? (e.g., 'the loading spinner appears')" "test_expect"

    echo ""
    echo "  ✓ Test defined:"
    echo "    name:    $test_name"
    echo "    setup:   $test_setup"
    echo "    action:  $test_action"
    echo "    expect:  $test_expect"
    echo ""
done

# ─── Step 6: Generate the test skeleton ──────────────────────────────────────
echo "────────────────────────────────────────────"
echo "STEP 3: GENERATING TEST SKELETON"
echo "────────────────────────────────────────────"
echo ""

# Generate actual Dart test code
{
    echo "import 'package:flutter_test/flutter_test.dart';"

    # Find imports needed
    grep -E "^import\s" "$PROD_FILE" 2>/dev/null | while read -r line; do
        if echo "$line" | grep -q "flutter_test"; then
            : # already have it
        else
            echo "$line"
        fi
    done

    echo ""
    echo "void main() {"
    echo "  group('$class_name', () {"

    for i in "${!test_cases[@]}"; do
        tc="${test_cases[$i]}"
        test_name=$(echo "${test_names[$i]:-$tc}" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')

        echo "    test('$test_name', () async {"
        echo "      // Setup: ${test_setups[$i]:-$tc}"
        echo "      // Action: ${test_actions[$i]:-$tc}"
        echo "      // Expect: ${test_expects[$i]:-$tc}"
        echo "      // TODO: implement this test"
        echo "    });"
    done

    echo "  });"
    echo "}"
} > "${TEST_FILE}.skeleton"

echo "Test skeleton written to: ${TEST_FILE}.skeleton"
echo ""
echo "Review the skeleton, then rename it to $TEST_FILE when ready."
echo ""
echo "  mv ${TEST_FILE}.skeleton $TEST_FILE"
echo ""

# ─── Step 7: Verify tests exist and fail ─────────────────────────────────────
echo "────────────────────────────────────────────"
echo "STEP 4: VERIFY TESTS FAIL"
echo "────────────────────────────────────────────"
echo ""

read_with_prompt "Have you renamed the skeleton to $TEST_FILE and filled in the TODOs? (y/n)" "done_writing" "n"

if [ "$done_writing" != "y" ]; then
    echo ""
    echo "Go write your tests. Come back when they're done."
    exit 0
fi

if [ ! -f "$TEST_FILE" ]; then
    echo "ERROR: $TEST_FILE not found. Did you rename the skeleton?"
    exit 1
fi

echo ""
echo "Running tests..."
echo ""

test_out=$(flutter test "$TEST_FILE" 2>&1) || true
echo "$test_out"

if echo "$test_out" | grep -qE "All tests passed"; then
    echo ""
    echo "⚠ WARNING: All tests passed!"
    echo ""
    echo "This means your tests are not actually testing anything yet."
    echo "TDD rule: tests must FAIL before you write production code."
    echo ""
    echo "Go back and make your tests actually assert something."
    exit 1
elif echo "$test_out" | grep -qE "FAILED|Some tests failed"; then
    echo ""
    echo "✓ Tests are failing as expected."
    echo ""
    echo "Now you can write production code to make them pass."
    echo ""
    echo "  cd $SCRIPT_DIR/../../packages/$PACKAGE"
    echo "  flutter test $TEST_FILE --update-goldens  # if needed"
    echo ""
    echo "When done, run: flutter test $TEST_FILE"
else
    echo ""
    echo "⚠ Could not determine test result. Check output above."
    exit 1
fi

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  TDD cycle complete. Write production code to pass.     ║"
echo "╚══════════════════════════════════════════════════════════╝"
