#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SIM_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
PROJECT_ROOT="$(cd "${SIM_DIR}/.." && pwd)"
RUN_DIR="$(pwd)"

IMC_RUN_DIR="${1:-${RUN_DIR}/cov_work/sync_fifo/assertion_run}"
IMC_REPORT_DIR="${2:-${RUN_DIR}/reports}"

if [[ ! -d "${IMC_RUN_DIR}" ]]; then
    echo "ERROR: Coverage run directory not found:"
    echo "${IMC_RUN_DIR}"
    exit 1
fi

mkdir -p "${IMC_REPORT_DIR}"

export IMC_RUN_DIR
export IMC_REPORT_DIR

echo "Project root         : ${PROJECT_ROOT}"
echo "Run directory        : ${RUN_DIR}"
echo "Coverage database    : ${IMC_RUN_DIR}"
echo "Report output folder : ${IMC_REPORT_DIR}"

imc -exec "${SCRIPT_DIR}/imc_report.tcl"

echo
echo "Coverage reports generated:"
echo "${IMC_REPORT_DIR}/coverage_summary.txt"
echo "${IMC_REPORT_DIR}/coverage_detailed.txt"