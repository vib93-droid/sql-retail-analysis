
# sql-retail-analysis

# SQL Retail Analysis

Intermediate SQL queries on a retail sales dataset using PostgreSQL. 
Covers aggregation, filtering, computed columns, null handling, and 
anomaly detection.

---

## Analyses

### Q1 — Hourly Sales Aggregation
Aggregated total sales by date and hour, excluding returns, filtered 
to hours where revenue exceeded $25,000.
**Concepts:** GROUP BY, HAVING, SUM, EXTRACT, DATE, WHERE

### Q2 — Discount Percentage Analysis
Computed discount percentage per transaction and filtered for 
transactions where discount exceeded 50% of transaction value.
**Concepts:** Computed columns, ORDER BY DESC, WHERE with derived expressions

### Q3 — Tax-Exempt Transaction Identification
Identified transactions with zero tax rate (excluding groceries) or 
notes flagging exemption using pattern matching.
**Concepts:** LOWER(), NOT LIKE, LIKE, compound OR/AND logic

### Q4 — Payment Discrepancy Detection
Flagged transactions where total payments deviated from billed amount 
by more than $0.50, handling nullable second payment with COALESCE.
**Concepts:** COALESCE, ABS(), null handling, payment reconciliation logic

---

## Tools

| Tool | PostgreSQL |
|------|------------|
| Dataset | retail_sales (transactional retail data) |
| Skills | Aggregation, filtering, computed columns, null safety, anomaly detection |

---

## File Structure

```
sql-retail-analysis/
│
├── retail_analysis.sql    # All queries with comments
└── README.md
```
