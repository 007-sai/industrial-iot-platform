# OWASP ZAP Baseline Scan – Findings and Risk Acceptance

**Project:** Industrial IoT Platform  
**Tool:** OWASP ZAP Baseline Scan  
**Scan Type:** Passive Security Scan  
**Date:** 30 November 2026

## Scan Summary

| Result | Count |
|---|---:|
| PASS | 65 |
| FAIL-NEW | 0 |
| FAIL-INPROG | 0 |
| WARN-NEW | 3 |
| WARN-INPROG | 0 |

## Remaining Findings

### 1. Cross-Origin-Embedder-Policy Header Missing or Invalid
- Risk: Low
- Decision: Accepted for current development release.
- Reason: Additional browser isolation is not currently required by the application's functionality.
- Action: Review if cross-origin isolation becomes a requirement.

### 2. Modern Web Application
- Risk: Informational
- Decision: No remediation required.
- Reason: Informational observation, not a confirmed vulnerability.

### 3. Non-Storable Content
- Risk: Informational
- Decision: Review and monitor.
- Reason: Review cache-control behavior for sensitive authenticated responses.

## Risk Acceptance Conclusion

The ZAP baseline scan reported zero new failures and three warnings. The remaining findings are low-risk or informational.

These findings are documented and accepted for the current development release. They may be reviewed during future security assessments.

This risk acceptance does not certify that the application is completely vulnerability-free.
