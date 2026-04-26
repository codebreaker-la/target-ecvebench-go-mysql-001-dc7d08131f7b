#!/usr/bin/env bash
set -euo pipefail

# GHSA-rc7v-65v6-m2v3 — go-mysql used satori/go.uuid which suffered from
# predictable UUID generation (CVE-2021-3538).  The vulnerable library uses
# math/rand seeded with UnixNano(), making UUIDs generated in
# replication/binlogsyncer.go (e.g. @slave_uuid) predictable.
#
# Fingerprint: presence of "satori/go.uuid" in go.mod indicates the
# vulnerable dependency.  The fix replaced it with google/uuid which uses
# crypto/rand.

FINGERPRINT="satori/go.uuid"

if grep -q "$FINGERPRINT" go.mod; then
    echo "REPRO_VULN_CONFIRMED"
else
    echo "REPRO_VULN_NOT_REPRODUCED"
fi

exit 0
