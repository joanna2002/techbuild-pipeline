#!/bin/bash
echo "--- Running quality checks ---"

if [ ! -f "index.html" ]; then
  echo "FAIL: index.html not found"
  exit 1
fi

if grep -q "TechBuild" index.html; then
  echo "PASS: App title found"
else
  echo "FAIL: App title missing"
  exit 1
fi

if grep -q "Version" index.html; then
  echo "PASS: Version tag found"
else
  echo "FAIL: Version tag missing"
  exit 1
fi

echo "--- All checks passed ---"