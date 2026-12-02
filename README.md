# Air-Cargo-Operational-And-Revenue-Optimization-Sql
## Project Overview
Air Cargo, an aviation company providing passenger and freight services, faced challenges in route management and identifying high-value customers.  
This project analyzes flight, route, and customer ticketing data to:
- Identify regular passengers for targeted promotions
- Pinpoint high-traffic routes to optimize aircraft capacity
- Analyze ticket sales trends
----
**Goal**: Improve operational efficiency, maximize revenue, and enhance the customer travel experience through data-driven insights.
-----

## Technical Stack
- **Database**: MySQL / PostgreSQL
- **Core Concepts**: Multi-table Joins, Subqueries, Window Functions, OLAP (ROLLUP), Indexing, Execution Plans (EXPLAIN), Role-Based Access Control (RBAC), Stored Procedures, Views
-----
## Key Contributions
- Designed and initialized relational database schema (AirCargo) for Tickets, Routes, Passengers, and Customers
- Created comprehensive Entity-Relationship Diagram (ERD)
- Built customer lifecycle & segmentation analytics (premium passengers, conversion funnel)
- Developed revenue optimization models using CASE/IF logic and Window Functions
- Applied OLAP ROLLUP for multi-level ticket sales summaries
- Implemented indexing + query optimization using EXPLAIN plans
- Enforced database security with RBAC
- Created reusable Views and automated Stored Procedures for long-haul route monitoring
-----
## Key Metrics & Impact
- 4 core operational datasets interconnected
- 18 advanced analytical queries executed
- Query performance improved via indexing and execution plan analysis
- Automated procedures for long-haul routes (> 2,000 miles)
-----
 ## Project Structure
 data/Sample datasets
 sql/All SQL scripts (schema → analytics)
 docs/ERD and supporting documents
 README.md
