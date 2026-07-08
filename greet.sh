#!/usr/bin/env bash
# A tiny greeting utility.

say_hello() {
  local name="$1"
  echo "Hello, ${name}!"
}
