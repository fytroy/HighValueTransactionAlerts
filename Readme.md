 🏦 Automated High-Value Transaction Alert System

![SQL Server](https://img.shields.io/badge/SQL%20Server-2022%20Express-red) ![PowerShell](https://img.shields.io/badge/Automation-PowerShell-blue) ![SSRS](https://img.shields.io/badge/Reporting-SSRS-yellow)

A full-stack data engineering project that simulates banking transactions, detects high-value anomalies (>1M), and automates critical alerts to stakeholders via a custom email pipeline.

 📖 Project Overview
In a typical enterprise environment, SQL Server Agent handles automation. However, this project demonstrates how to engineer a custom automation layer using PowerShell to overcome the limitations of SQL Server Express Edition (which lacks the Agent). This mimics a real-world scenario where a Data Officer must build robust tools despite infrastructure constraints.

 Key Features
 Data Simulation: Generates realistic banking transaction streams (transfers, withdrawals) with randomized amounts.
 Anomaly Detection: SQL logic flags transactions exceeding the 1,000,000 threshold.
 Hybrid Automation: A custom PowerShell script extracts the SSRS report as a PDF and bypasses standard SMTP blocks using TLS 1.2.
 Security: Uses Google App Passwords for secure, 2-Step Verification compatible email delivery.

---

 ⚙️ Architecture

`SQL Database` ➔ `SSRS Report Server` ➔ `PowerShell Script` ➔ `SMTP Relay (Gmail)` ➔ `Stakeholder Inbox`

---

 📸 Screenshots

 1. The High-Value Report
A preview of the generated PDF showing flagged transactions.
![Report Preview](./assets/report_preview.png)

 2. Automation Success
PowerShell script successfully bypassing timeouts and delivering the payload.
![Email Success](./assets/email_success.png)

---

 🛠️ Implementation Guide

 Phase 1: Database Setup
Run the scripts in the `/database` folder to initialize the environment.
```sql
-- From 01_schema_setup.sql
CREATE TABLE DailyTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountNo VARCHAR(20),
    Amount DECIMAL(18, 2),
    Status VARCHAR(20)
);