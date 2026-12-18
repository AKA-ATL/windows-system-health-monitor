# Testing and Validation

## Test Environment

- Test date: December 18, 2026
- Operating system: Windows 11 Pro (64-bit)
- PowerShell version: 5.1
- Testing methods: Functional, boundary, integration, and repeatability testing

## Functional Testing

Objective: Verify that the memory alert logic returns the appropriate status under different simulated conditions.

| Test ID | Input | Expected | Actual   | Result |
| ------- | ----- | -------- | -------- | ------ |
| FT-001  | 75%   | NORMAL   | NORMAL   | PASS   |
| FT-002  | 85%   | WARNING  | WARNING  | PASS   |
| FT-003  | 95%   | CRITICAL | CRITICAL | PASS   |

## Boundary Testing

Objective: Verify that alert classifications change correctly at the established thresholds.

| Test ID | Input  | Expected | Actual   | Result |
| ------- | ------ | -------- | -------- | ------ |
| BT-001  | 79.99% | NORMAL   | NORMAL   | PASS   |
| BT-002  | 80%    | WARNING  | WARNING  | PASS   |
| BT-003  | 89.99% | WARNING  | WARNING  | PASS   |
| BT-004  | 90%    | CRITICAL | CRITICAL | PASS   |

## Integration Testing

Objective: Verify that the individual diagnostic components work together within a reusable PowerShell script.

| Test ID | Component                              | Result |
| ------- | -------------------------------------- | ------ |
| IT-001  | Operating system information retrieval | PASS   |
| IT-002  | Memory utilization calculation         | PASS   |
| IT-003  | Process monitoring                     | PASS   |
| IT-004  | Disk storage analysis                  | PASS   |
| IT-005  | Running service collection             | PASS   |
| IT-006  | Generation of four CSV reports         | PASS   |
| IT-007  | Timestamped directory creation         | PASS   |
| IT-008  | Memory alert status generation         | PASS   |
| IT-009  | System summary CSV validation          | PASS   |

## Repeatability Testing

The complete script was executed twice to verify that diagnostic reports could be generated repeatedly without overwriting previous results.

| Execution | Reports Generated | Unique Directory | Result |
| --------- | ----------------- | ---------------- | ------ |
| Run 1     | 4                 | Yes              | PASS   |
| Run 2     | 4                 | Yes              | PASS   |

## Troubleshooting

| Issue                                       | Resolution                                                           |
| ------------------------------------------- | -------------------------------------------------------------------- |
| Pipeline parameter binding error            | Corrected incompatible command chaining                              |
| CommandNotFoundException                    | Corrected variable assignment syntax                                 |
| Conditional statement errors                | Executed the complete conditional block together                     |
| Script execution restriction                | Identified the effective PowerShell execution policy                 |
| Incorrect report selected during validation | Used dynamic directory selection to retrieve the latest report       |

## Test Summary

- Functional tests: 3/3 passed
- Boundary tests: 4/4 passed
- Integration checks: 9/9 passed
- End-to-end executions: 2/2 successful

All documented checks passed within the tested environment.

## Known Limitations

- Tested on Windows 11 Pro with PowerShell 5.1 only.
- Monitoring is performed on demand rather than continuously.
- Alert thresholds are fixed within the script.
- CPU utilization is not currently monitored.
- Comprehensive exception handling is not implemented.
- Detailed content validation of every generated report remains a future testing improvement.

## Conclusion

Version 1.0 successfully demonstrated automated system diagnostics, memory alert classification, CSV report generation, and historical report preservation within the tested environment.

Actual device diagnostic reports are excluded from the public repository for privacy and security purposes.
