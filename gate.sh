#!/bin/sh
# The gate: the library is valid as rolesmith reads it, every role, skill and tool,
# and each document fits its kind (docfit.toml).
set -eu
cd "$(dirname "$0")"
rolesmith check
docfit check
