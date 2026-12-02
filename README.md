# E.25 native APEXlang qualification

Synthetic E.5/E.6 greeting fixture imported from public APEX_CICD_E.24-verifier b16a97b; shared E.22-derived apxTest 0.3.0 algorithms unchanged. E24 names identify the qualified fixture, not sprint lifecycle. SQLcl PROJECT alone stages/verifies/releases/packages/deploys; Actions exposes each step. The workflow preserves raw and native-attested reports and requires successful upstream execution/cleanup before publishing Testing success.

The cleanup_failure dispatch input causes a controlled failure only after actual private-file/database removal. It establishes status propagation and never simulates Oracle tests. Final clean run must execute fresh native setup/tests. Configure APXTEST_CONTROLLER and APXTEST_TRUST independently for the exact controller/workflow blob. Detailed sprint scope, receipts and limitations are in APEX_CICD progress/E.25. No production adoption or mixed-format success is claimed.
