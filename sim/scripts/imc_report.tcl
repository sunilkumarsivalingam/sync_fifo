# Load the coverage run directory containing the UCD/UCM files
load -run $env(IMC_RUN_DIR)

# Overall coverage summary
report -list \
    -metrics all \
    -assertionStatus \
    -out "$env(IMC_REPORT_DIR)/coverage_summary.txt"

# Detailed coverage and assertion report
report -detail \
    -metrics all \
    -assertionStatus \
    -all \
    -text \
    -out "$env(IMC_REPORT_DIR)/coverage_detailed.txt"

exit