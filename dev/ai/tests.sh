#!/bin/bash
set -e

set -a
source "$(dirname "$0")/../../.env"
set +a

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# ─── Golden style reference (baked in) ───────────────────────────────────────
STYLE_CONTENT=$(cat << 'DART'
/*
 * Copyright (C) 2026 [The Organisation]
 * This file is subject to the license agreement found in the
 * root of this project in the file: license.md
 */

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:core/registry/menu.dart';

void main() {
  group('registry/menu', () {
    test('menuRegistry is initialized with core entries', () {
      /// Verifies the registry starts with the expected core keys.
      expect(menuRegistry.containsKey('home'), isTrue);
      expect(menuRegistry.containsKey('ai'), isTrue);
      expect(menuRegistry.containsKey('sync'), isTrue);
    });

    test('registerMenus merges new entries into menuRegistry', () {
      /// Verifies that calling registerMenus adds new keys.
      final before = menuRegistry.length;
      registerMenus({
        'test_item': (labels) => SizedBox(),
      });
      expect(menuRegistry.length, before + 1);
      expect(menuRegistry.containsKey('test_item'), isTrue);
    });

    test('MenuBuilder returns a Widget when invoked', () {
      /// Verifies that a registered builder produces a valid Widget.
      final builder = menuRegistry['home']!;
      final widget = builder({});
      expect(widget, isA<Widget>());
    });
  });
}
DART
)

# ─── Args ────────────────────────────────────────────────────────────────────
PACKAGE="$1"
PRODUCTION_FILE="$2"
FORCE="$3"

if [ -z "$PACKAGE" ]; then
    echo "Usage: $0 <core|client|corp> <path/to/production_file.dart|all> [force]"
    echo ""
    echo "Modes:"
    echo "  <file>       Generate test for a single file"
    echo "  all          Generate tests for missing files only"
    echo "  all force    Overwrite ALL tests (including existing)"
    echo ""
    echo "Examples:"
    echo "  $0 core lib/registry/menu.dart"
    echo "  $0 core all"
    echo "  $0 core all force"
    exit 1
fi

cd "$SCRIPT_DIR/../../packages/$PACKAGE"

# ─── Generate a single test ──────────────────────────────────────────────────
generate_test() {
    local FILE="$1"
    local IMPORT_PATH="package:${PACKAGE}/${FILE#lib/}"
    local TEST_FILE="${FILE/lib\//test/}"
    TEST_FILE="${TEST_FILE%.dart}_test.dart"
    local TEST_DIR="$(dirname "$TEST_FILE")"
    mkdir -p "$TEST_DIR"

    local FILE_CONTENT
    FILE_CONTENT=$(cat "$FILE")

    echo "─────────────────────────────────────────────"
    echo "Production:  $FILE"
    echo "Test target: $TEST_FILE"
    echo ""

    local PROMPT
    PROMPT="Write a complete unit test file for the production code below.

    Rules:
    - Output ONLY valid Dart test code. No markdown fences, no explanation.
    - Include a file header comment with: description of what is being tested, list of test cases.
    - Use package:flutter_test (NOT package:test).
    - ALWAYS use package: imports (e.g. import 'package:core/...'). NEVER use relative imports (e.g. import 'ai.dart').
    - Mock external dependencies.
    - Follow the import style and structure of the reference test file.
    - Every test case needs a doc comment (///) explaining what it verifies.
    - ALWAYS include all necessary imports. If the test uses Flutter widgets (Container, SizedBox, Text, etc.), import 'package:flutter/widgets.dart'. If it uses Flutter testing utilities, import 'package:flutter_test/flutter_test.dart'. Never assume imports are available.
    - The output must compile with zero errors. Verify that every symbol used has a corresponding import.
    - You MUST import the production file: import '${IMPORT_PATH}';

    === REFERENCE TEST (style reference) ===
    ${STYLE_CONTENT}

    === PRODUCTION CODE: ${FILE} ===
    ${FILE_CONTENT}

    === END ===

    Write the complete test file for ${FILE}:"

    local RESPONSE
    RESPONSE=$(curl -s "$OLLAMA_URL" \
        -H "Content-Type: application/json" \
        -d "{
            \"model\": \"${MODEL}\",
            \"messages\": [
                {\"role\": \"system\", \"content\": \"You are an expert Dart/Flutter test writer. You output ONLY valid Dart test code with doc comments. No markdown, no code fences, no explanation.\"},
                {\"role\": \"user\", \"content\": \"$(echo "$PROMPT" | sed 's/"/\\"/g' | tr '\n' ' ')\"}
            ],
            \"temperature\": 0.2,
            \"max_tokens\": 8192
        }")

    local TEST_CODE
    TEST_CODE=$(echo "$RESPONSE" | python3 -c "import sys,json; print(json.load(sys.stdin)['choices'][0]['message']['content'])" 2>/dev/null)

    # Strip markdown fences
    TEST_CODE=$(echo "$TEST_CODE" | sed '/^```/d')

        # Force flutter_test over package:test
        if echo "$TEST_CODE" | grep -q "package:test/test.dart"; then
            TEST_CODE=$(echo "$TEST_CODE" | sed "s|import 'package:test/test.dart';|import 'package:flutter_test/flutter_test.dart';|")
        fi

        # Auto-inject missing Flutter imports
        if echo "$TEST_CODE" | grep -qE "Container|SizedBox|Text\(|Icon\(|Widget" && \
           ! echo "$TEST_CODE" | grep -q "package:flutter/widgets.dart"; then
            TEST_CODE=$(echo "$TEST_CODE" | sed "/^import /a import 'package:flutter/widgets.dart';")
        fi

        if echo "$TEST_CODE" | grep -qE "WidgetTester|testWidgets|pumpWidget" && \
           ! echo "$TEST_CODE" | grep -q "package:flutter_test/flutter_test.dart"; then
            TEST_CODE=$(echo "$TEST_CODE" | sed "/^import /a import 'package:flutter_test/flutter_test.dart';")
        fi

        # Fix relative imports → package imports
        TEST_CODE=$(echo "$TEST_CODE" | sed -E "s|import '(\.\./)+([^/]+\.dart)'|import 'package:${PACKAGE}/\2';|g")
        TEST_CODE=$(echo "$TEST_CODE" | sed -E "s|import '([^./][^/]*\.dart)'|import 'package:${PACKAGE}/lib/\1';|g")

        # Auto-inject the production file import if missing
        if ! echo "$TEST_CODE" | grep -q "import '${IMPORT_PATH}'"; then
            TEST_CODE=$(echo "$TEST_CODE" | sed "/^import /a import '${IMPORT_PATH}';")
        fi

    echo "$TEST_CODE" > "$TEST_FILE"
    echo "  ✓ Saved: $TEST_FILE"
}

# ─── Dispatch ────────────────────────────────────────────────────────────────
if [ "$PRODUCTION_FILE" == "all" ]; then
    echo "Model:       $MODEL"
    echo "Package:     $PACKAGE"
    echo "Mode:        ALL"
    [ "$FORCE" == "force" ] && echo "Force:       YES (overwriting all)"
    echo ""

    COUNT=0
    SKIPPED=0

    while IFS= read -r FILE; do
        TEST_FILE="${FILE/lib\//test/}"
        TEST_FILE="${TEST_FILE%.dart}_test.dart"

        if [ -f "$TEST_FILE" ] && [ "$FORCE" != "force" ]; then
            SKIPPED=$((SKIPPED + 1))
            echo "  ↷ Skipped (test exists): $FILE"
            continue
        fi

        COUNT=$((COUNT + 1))
        generate_test "$FILE"
    done < <(find lib -name "*.dart" | sort)

    echo ""
    echo "─────────────────────────────────────────────"
    if [ "$SKIPPED" -gt 0 ]; then
        echo "Done: $COUNT generated, $SKIPPED skipped"
    else
        echo "Done: $COUNT generated"
    fi
    echo ""
    echo "Running all tests..."
    flutter test

elif [ -n "$PRODUCTION_FILE" ]; then
    if [ ! -f "$PRODUCTION_FILE" ]; then
        echo "File not found: packages/$PACKAGE/$PRODUCTION_FILE"
        exit 1
    fi

    echo "Model:       $MODEL"
    echo "Package:     $PACKAGE"
    echo ""
    generate_test "$PRODUCTION_FILE"
    echo ""
    echo "Running test..."
    flutter test "${PRODUCTION_FILE/lib\//test/}"

else
    echo "Usage: $0 <core|client|corp> <path/to/production_file.dart|all> [force]"
    exit 1
fi
