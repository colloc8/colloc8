#!/usr/bin/env bash
set -uo pipefail

# Resolve the project root regardless of where the script is invoked from
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

if [ ! -f "${ROOT_DIR}/pubspec.yaml" ]; then
  echo "Error: Could not find root pubspec.yaml at ${ROOT_DIR}"
  exit 1
fi

failed_packages=()
passed_packages=()
skipped_packages=()

run_tests_in() {
  local name="$1"
  local dir="$2"

  if [ ! -d "${dir}/test" ] || [ -z "$(find "${dir}/test" -name '*_test.dart' -print -quit)" ]; then
    echo "========================================"
    echo "SKIPPED: ${name} (no *_test.dart files found)"
    echo "========================================"
    skipped_packages+=("${name}")
    return
  fi

  echo "========================================"
  echo "TESTING: ${name} (${dir})"
  echo "========================================"

  if (cd "${dir}" && flutter test); then
    passed_packages+=("${name}")
  else
    failed_packages+=("${name}")
  fi
  echo ""
}

# 1. Run tests in all workspace packages (packages/core, packages/client, packages/corp, etc.)
if [ -d "${ROOT_DIR}/packages" ]; then
  for pkg_dir in "${ROOT_DIR}"/packages/*/; do
    [ -d "${pkg_dir}" ] || continue
    pkg_dir="${pkg_dir%/}"
    pkg_name="packages/$(basename "${pkg_dir}")"
    if [ -f "${pkg_dir}/pubspec.yaml" ]; then
      run_tests_in "${pkg_name}" "${pkg_dir}"
    fi
  done
fi

# 2. Run tests in the root app shell
run_tests_in "app (root)" "${ROOT_DIR}"

# 3. Print summary
echo "========================================"
echo "TEST SUMMARY"
echo "========================================"
echo "Passed  (${#passed_packages[@]}): ${passed_packages[*]:-none}"
echo "Skipped (${#skipped_packages[@]}): ${skipped_packages[*]:-none}"
echo "Failed  (${#failed_packages[@]}): ${failed_packages[*]:-none}"

if [ "${#failed_packages[@]}" -gt 0 ]; then
  exit 1
fi
