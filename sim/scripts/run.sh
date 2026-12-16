#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SIM_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
PROJECT_ROOT="$(cd "${SIM_DIR}/.." && pwd)"
RUN_DIR="$(pwd)"

echo "Project root : ${PROJECT_ROOT}"
echo "Run directory: ${RUN_DIR}"

xrun \
    -64bit \
    -sv \
    -f "${SCRIPT_DIR}/filelist.f" \
    -top sync_fifo_tb \
    -access +rwc \
    -timescale 1ns/1ps \
    -coverage all \
    -abvcoveron \
    -abvrecordvacuous \
    -covoverwrite \
    -covworkdir "${RUN_DIR}/cov_work" \
    -covscope sync_fifo \
    -covtest assertion_run \
    +TEST_NAME=sanity_test \
    +NUM_TRANSACTIONS=20 \
    -l "${RUN_DIR}/xrun.log"