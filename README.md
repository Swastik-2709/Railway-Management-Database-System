# Railway Management System (DBMS Project)

A relational database management system designed to automate, secure, and streamline core railway operations, including passenger bookings, train scheduling, route allocation, and financial tracking.

## 🎓 Course Details

- **Course:** CSN205 - Database Management System
- **Institution:** DIT University, Dehradun
- **Supervised By:** Dr. Pinki Kumari
- **Submitted By:** Sarthak Dhiman, Dhairya Mishra, Swastik Sachan (Section P)

## 🏗️ Database Schema & Entities

The database (`railway_db`) consists of the following core entities interconnected through structural constraints:

1. **Station:** Handles station identity, city, and state locations.
2. **Train:** Logs train metrics, types (Rajdhani, Shatabdi, etc.), and operational capacity.
3. **Route:** Charts physical pathways and distances between source and destination stations.
4. **Schedule:** Tracks departure/arrival timings and real-time seating availability.
5. **Seat & Passenger:** Maintains seat categories (Sleeper, 3AC, 2AC, 1AC) and distinct passenger demographics.
6. **Booking & Payment:** Secures ticket statuses and transactional details across multiple financial streams.
7. **Staff:** Manages workforce details and assignments linked to respective trains.

## 📊 Analytics & Advanced Queries Included

The project implements critical relational analytics using multi-table `JOINs` and aggregations:
- Querying optimal trains between specific source-destination metrics.
- Generating passenger-specific booking manifests and transactional lifecycles.
- Auditing real-time seat metrics and isolating active waitlists/cancelled inventories.
- Aggregating financial metrics to compile total revenue metrics per train route.

## 🚀 Deployment Instructions

1. Clone this repository or download the source folder.
2. Open your MySQL Workbench or Command Line Client.
3. Execute the schema file to deploy the entire ecosystem:
   ```sql
   SOURCE database/railway_schema.sql;
1. Clone this repository or download the source folder.
2. Open your MySQL Workbench or Command Line Client.
3. Execute the schema file to deploy the entire ecosystem:
   ```sql
   SOURCE database/railway_schema.sql;
