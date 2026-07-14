# Campus Equipment Lending Database

## Overview
This project is a simple relational database for a university equipment lending desk. Students can check out items like laptops, cameras, microphones, and projectors for short-term use. The database tracks who borrowed what, when it was checked out, when it's expected back, and when it was actually returned. This replaces the old paper-based tracking system with something the staff can query directly.

## Tables

**Student**
- Primary key: `StudentID`
- Stores each student's first name, last name, and email.

**Item**
- Primary key: `ItemID`
- Stores each piece of equipment's name, category (like camera or laptop), and current status (available, checked out, or in maintenance).

**Loan**
- Primary key: `LoanID`
- Records each time a student borrows an item, including checkout date, expected return date, and actual return date (left blank if not yet returned).

## Table Relationships
- `Loan.StudentID` references `Student.StudentID`
- `Loan.ItemID` references `Item.ItemID`

Each loan connects one student to one item. A student can have multiple loans, and an item can have multiple loans over time (just not active at the same time).

## How to Run
1. Open a terminal in this project folder.
2. Create and populate the database: 