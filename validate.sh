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
```

**`README.md`**
```
# TechBuild Pipeline Demo
A CI/CD pipeline demo using GitHub Actions.
```

---

### Step 2 — Create the Pipeline File

This is the most important part. Create this exact folder structure inside your project:
```
.github/
  workflows/
    pipeline.yml