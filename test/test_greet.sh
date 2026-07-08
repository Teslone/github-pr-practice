#!/usr/bin/env bash
set -e

# shellcheck source=../greet.sh
source "$(dirname "$0")/../greet.sh"

result=$(say_hello "World")
expected="Hello, World!"
if [ "$result" != "$expected" ]; then
  echo "FAIL: expected '$expected', got '$result'"
  exit 1
fi
echo "PASS: say_hello greets a given name correctly"

result=$(say_hello "")
expected="Hello, !"
if [ "$result" != "$expected" ]; then
  echo "FAIL: expected '$expected', got '$result'"
  exit 1
fi
echo "PASS: say_hello handles an empty name without error"
