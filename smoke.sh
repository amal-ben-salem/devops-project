#!/bin/bash
set -e

sleep 3

echo "Running smoke test..."
RESPONSE=$(curl -s http://localhost:3000 || true)
echo "Response: $RESPONSE"

echo "$RESPONSE" | grep "Hello DevOps"

if [ $? -eq 0 ]; then
    echo "SMOKE TEST PASSED"
    exit 0
else
    echo "SMOKE TEST FAILED"
    exit 1
fi
