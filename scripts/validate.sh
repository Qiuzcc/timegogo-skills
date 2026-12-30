#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
exec ruby -E UTF-8 scripts/validate.rb
