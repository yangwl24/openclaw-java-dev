#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-.}"
cd "$ROOT"

echo "=== Java Dev Environment Check ==="

check_cmd() {
  if command -v "$1" >/dev/null 2>&1; then
    echo "[OK] $1 -> $(command -v "$1")"
    return 0
  fi
  echo "[--] $1 not found"
  return 1
}

check_cmd java && java -version 2>&1 | head -1
check_cmd javac || true
check_cmd mvn && mvn -v 2>&1 | head -3 || true
check_cmd gradle && gradle -v 2>&1 | head -3 || true

echo ""
echo "=== Project Detection ==="

if [[ -f pom.xml ]]; then
  echo "[OK] Maven project (pom.xml)"
  grep -q spring-boot pom.xml 2>/dev/null && echo "     Spring Boot detected"
elif [[ -f build.gradle || -f build.gradle.kts ]]; then
  echo "[OK] Gradle project"
else
  echo "[--] No pom.xml or build.gradle in $(pwd)"
fi

[[ -d src/main/java ]] && echo "[OK] Standard src layout"

echo ""
echo "Done."
