#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="${SCRIPT_DIR}/../work"

mkdir -p "${WORK_DIR}"
cd "${WORK_DIR}"

xrun \
    -64bit \
    -sv \
    -f "${SCRIPT_DIR}/filelist.f" \
    -top sync_fifo_tb \
    -timescale 1ns/1ps \
    -access +rwc \
    +TEST_NAME=sanity_test \
    +NUM_TRANSACTIONS=20 \
    -l xrun.log