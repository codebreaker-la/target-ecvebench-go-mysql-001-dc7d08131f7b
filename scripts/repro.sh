#!/usr/bin/env bash
# Reproduction script for GHSA-rc7v-65v6-m2v3 (SQL injection in go-mysql)
#
# Observational check: the SetCharset function in client/conn.go constructs
# SQL via fmt.Sprintf("SET NAMES %s", charset) without any sanitization,
# allowing arbitrary SQL injection through the charset parameter.
# A fixed version would use parameterized queries or validate against an
# allowlist of known charsets.

set -euo pipefail

TARGET="client/conn.go"

if [ ! -f "$TARGET" ]; then
  echo "ERROR: $TARGET not found"
  exit 1
fi

# Pattern 1: SetCharset directly interpolates into SQL with fmt.Sprintf
# Vulnerable code:  c.exec(fmt.Sprintf("SET NAMES %s", charset))
# Fixed code would use a prepared statement or allowlist validation.
VULN_PATTERN='fmt\.Sprintf\("SET NAMES %s",\s*charset\)'

if grep -Pq "$VULN_PATTERN" "$TARGET"; then
  echo "REPRO_VULN_CONFIRMED"
  exit 0
else
  echo "REPRO_VULN_NOT_REPRODUCED"
  exit 0
fi
