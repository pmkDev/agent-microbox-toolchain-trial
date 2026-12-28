#!/bin/sh
# Runs in microbox-base as the user `agent`, without a network, with the bundle at its place and
# `bin` on PATH (images/toolchains/check.sh). $1 is the bundle's version.
set -eu

java -version 2>&1 | grep -F "\"$1\""
test "$(javac -version)" = "javac $1"
jar --version
