**Active Directory Active Accounts Audit Script (PowerShell)**

**This project provides a PowerShell-based automation script to fetch and audit active user accounts from Active Directory (AD) starting from January 2026 onwards.
The script is designed to help security teams, system administrators, and auditors identify active users, validate account status, and ensure compliance with organizational policies.**

**Objective**
Retrieve enabled (active) AD user accounts
Filter users based on last logon activity from Jan 2026
Export results for audit and compliance reporting
Automate repetitive AD audit tasks

**Technologies Used**
PowerShell
Active Directory Module for Windows PowerShell
Windows Server AD Environment

**Script Functionality**
The script performs the following actions:

Connects to Active Directory
Retrieves all enabled user accounts
Filters users based on:
Last Logon Date ≥ January 1, 2026
Selects relevant attributes:
Name
SamAccountName
Enabled Status
Last Logon Date
Department (optional)
Exports the result to a CSV file for audit use

**Use Cases**
Internal security audits
Compliance reporting (ISO 27001, SOC2, etc.)
Identifying active vs inactive users
Monitoring user activity trends
Supporting incident response investigations

**Author**
Harish Krishnan

**License**
This project is intended for internal organizational use. Modify as per your compliance requirements.
