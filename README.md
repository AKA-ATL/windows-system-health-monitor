# Windows System Health Monitor

A PowerShell automation project designed to simplify Windows system diagnostics, resource monitoring, and reporting.

## Project Background

I developed this project after experiencing consistently high memory utilization on a Windows laptop. I wanted to better understand what was consuming system resources and create a reusable tool that could automate the diagnostic process.

My goal was to strengthen my PowerShell scripting, Windows administration, troubleshooting, and automation skills while solving a practical problem.

## Features

- Collects Windows operating system information.
- Calculates physical memory utilization.
- Generates automated memory utilization alerts.
- Identifies the ten most memory-intensive processes.
- Analyzes local disk storage utilization.
- Retrieves running Windows services.
- Exports four Excel-compatible CSV reports.
- Creates timestamped directories to preserve historical reports.

## Technologies Used

- Windows PowerShell 5.1
- Windows 11 Pro
- Common Information Model (CIM)
- Windows Management Instrumentation (WMI)
- Microsoft Excel
- CSV
- GitHub

## System Requirements

- Windows operating system
- Windows PowerShell 5.1
- Authorization to execute local PowerShell scripts

No additional software or virtual machines are required to generate reports.

## Usage

1. Download or clone this repository.
2. Open Windows PowerShell.
3. Navigate to the directory containing the script.
4. Execute the following command:

    .\SystemHealthMonitor.ps1

Reports are automatically saved to the SystemHealthMonitor folder within the current user's Windows profile.

## Memory Alert Thresholds

| Memory Utilization | Status |
| ------------------ | ------ |
| Below 80%          | NORMAL |
| 80% to below 90%   | WARNING |
| 90% or higher      | CRITICAL |

These thresholds are custom monitoring criteria established for this project.

## Generated Reports

| Report              | Description                                      |
| ------------------- | ------------------------------------------------ |
| SystemSummary.csv   | Operating system and memory information          |
| TopProcesses.csv    | Top ten processes by physical memory working set |
| DiskStorage.csv     | Local disk capacity and utilization              |
| RunningServices.csv | Running Windows services                         |

Each execution creates a separate timestamped report directory to prevent previous reports from being overwritten.

## Testing and Validation

The project was tested on Windows 11 Pro using Windows PowerShell 5.1.

| Test Case          | Expected Result | Result |
| ------------------ | --------------- | ------ |
| 75% utilization    | NORMAL          | PASS   |
| 79.99% utilization | NORMAL          | PASS   |
| 80% utilization    | WARNING         | PASS   |
| 85% utilization    | WARNING         | PASS   |
| 89.99% utilization | WARNING         | PASS   |
| 90% utilization    | CRITICAL        | PASS   |
| 95% utilization    | CRITICAL        | PASS   |

Additional validation:

- Seven successful functional and boundary test cases.
- Two successful end-to-end script executions.
- Four diagnostic reports generated per execution.
- Historical reports preserved across multiple executions.
- Memory utilization and alert status verified against exported CSV data.

## Challenges and Lessons Learned

During development, I encountered and resolved several technical challenges:

- PowerShell pipeline parameter binding errors.
- Command syntax and variable assignment errors.
- Conditional statement execution errors.
- PowerShell execution policy restrictions.
- Variable scope differences between scripts and interactive sessions.

This project helped me develop a better understanding of scripting, troubleshooting, structured data, conditional logic, and technical documentation.

## Security and Privacy

The script collects diagnostic information without modifying system services, terminating processes, or changing system configurations.

Actual diagnostic reports from the development environment are excluded from this public repository to protect device information.

## Future Improvements

- Configurable alert thresholds.
- CPU utilization monitoring.
- Automated scheduled reporting.
- Historical resource utilization analysis.
- Interactive reporting dashboard.
- Improved error handling and logging.

## Author

Amia Lee

Information technology student at Kennedy-King College with interests in cloud computing, enterprise technology, security, and automation.

## License

This project is licensed under the MIT License.
