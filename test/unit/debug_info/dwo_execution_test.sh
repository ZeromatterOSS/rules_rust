#!/usr/bin/env bash
set -euo pipefail

cd "$TEST_SRCDIR/$TEST_WORKSPACE"
executables=0
for output in "$@"; do
    if [[ -d "$output" ]]; then
        count=0
        for dwo in "$output"/*; do
            [[ "$dwo" == *.dwo && -s "$dwo" ]]
            count=$((count + 1))
        done
        if [[ "$output" == */libdwo_impl_lib-* ]]; then
            [[ "$count" -gt 1 ]]
        fi
    else
        "$output"
        executables=$((executables + 1))
    fi
done
[[ "$executables" -eq 2 ]]
