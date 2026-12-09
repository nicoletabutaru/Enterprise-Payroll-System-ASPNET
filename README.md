# Enterprise Payroll & Employee Management System

A 3-tier web-based payroll management application built with **C#**, **ASP.NET Web Forms**, and **SQL Server**. Designed to automate employee salary computations, tax deductions, and printable financial reporting.

## Demo Video
*(Trage fișierul .mp4 aici în editorul GitHub)*

## Key Features & Architecture
* **3-Tier Architecture:** Clear separation between Presentation (`.aspx` / Master Page), Business Logic (C# Code-Behind & T-SQL), and Data Access (`ADO.NET` + `SQL Server`).
* **Database-Level Automation:** Real-time calculation of gross salary, pension (`CAS`), health insurance (`CASS`), taxable income, income tax, and net card transfer via an `INSTEAD OF INSERT, UPDATE` SQL Trigger (`TRG_CalculSalarii`).
* **Transactional Integrity:** Atomic batch updates and tax rate recalculations managed through a transactional Stored Procedure (`SP_ActualizeazaProcenteSiRecalculeaza`) with `COMMIT` / `ROLLBACK` handling.
* **Security & Multi-Layer Validation:** SHA-256 password hashing (`HASHBYTES`) for protected tax configuration, parameterized `ADO.NET` queries to prevent SQL Injection, and 3-tier input validation (ASP.NET Validators, C# checks, SQL `CHECK` constraints).
* **Asynchronous UI (AJAX):** Real-time server clock and dynamic ad rotation powered by `ScriptManager`, `UpdatePanel`, and `Timer` without full page postbacks.
* **Print-Ready Reporting & PDF Export:** Custom CSS `@media print` and `@page A3 landscape` formatting for payroll statements (with footer totals) and two-column individual payslips.

## Tech Stack
* **Backend:** C#, .NET Framework, ASP.NET Web Forms, ADO.NET
* **Database:** Microsoft SQL Server (T-SQL, Triggers, Stored Procedures)
* **Frontend:** HTML5, CSS3, JavaScript, ASP.NET AJAX
