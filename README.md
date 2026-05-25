# Railway Management System (DBMS Project)

A relational database management system designed to automate, secure, and streamline core railway operations, including passenger bookings, train scheduling, route allocation, and financial tracking.

## 🎓 Course Details
- [cite_start]**Course:** CSN205 - Database Management System [cite: 182, 184]
- [cite_start]**Institution:** DIT University, Dehradun [cite: 195]
- [cite_start]**Supervised By:** Dr. Pinki Kumari [cite: 188]
- [cite_start]**Submitted By:** Sarthak Dhiman, Dhairya Mishra, Swastik Sachan (Section P) [cite: 189, 191, 192, 193]

## 🏗️ Database Schema & Entities
[cite_start]The database (`railway_db`) consists of the following core entities interconnected through structural constraints[cite: 212, 247]:
1. [cite_start]**Station:** Handles station identity, city, and state locations[cite: 247].
2. [cite_start]**Train:** Logs train metrics, types (Rajdhani, Shatabdi, etc.), and operational capacity[cite: 248].
3. [cite_start]**Route:** Charts physical pathways and distances between source and destination stations[cite: 249].
4. [cite_start]**Schedule:** Tracks departure/arrival timings and real-time seating availability[cite: 251].
5. [cite_start]**Seat & Passenger:** Maintains seat categories (Sleeper, 3AC, 2AC, 1AC) and distinct passenger demographics[cite: 253, 254].
6. [cite_start]**Booking & Payment:** Secures ticket statuses and transactional details across multiple financial streams[cite: 255, 256].
7. [cite_start]**Staff:** Manages workforce details and assignments linked to respective trains[cite: 257].

## 📊 Analytics & Advanced Queries Included
[cite_start]The project implements critical relational analytics using multi-table `JOINs` and aggregations[cite: 272, 278]:
- [cite_start]Querying optimal trains between specific source-destination metrics[cite: 272].
- [cite_start]Generating passenger-specific booking manifests and transactional lifecycles[cite: 274].
- [cite_start]Auditing real-time seat metrics and isolating active waitlists/cancelled inventories[cite: 276, 280].
- [cite_start]Aggregating financial metrics to compile total revenue metrics per train route[cite: 278].

## 🚀 Deployment Instructions
1. Clone this repository or download the source folder.
2. Open your MySQL Workbench or Command Line Client.
3. Execute the schema file to deploy the entire ecosystem:
   ```sql
   SOURCE database/railway_schema.sql;