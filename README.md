# Uber Ride Booking Analysis Using SQL

## Project Overview

This project focuses on analysing real-world Uber ride booking data using **MySQL** to identify business insights and improve ride booking performance, revenue generation, operational efficiency, and customer experience.

The dataset was sourced from Kaggle and contains approximately **150,000 ride booking records**. The analysis was performed using SQL to explore booking trends, vehicle performance, revenue, cancellations, pickup and drop locations, waiting times, and customer ratings.

The main objective of this project is to solve real-world business problems through SQL-based data analysis and provide actionable insights that can support better business decisions.

## Dataset Information

- **Source:** Kaggle
- **Dataset:** Uber Ride Booking Dataset
- **Total Records:** Approximately 150,000
- **File Format:** CSV
- **Database:** MySQL

The dataset contains information related to ride bookings, vehicle types, booking status, revenue, cancellation reasons, pickup and drop locations, waiting times, and customer ratings.

## Tools & Technologies Used

- **MySQL:** Database management and querying
- **SQL:** Data exploration and business analysis
- **Kaggle:** Dataset source
- **GitHub:** Project documentation and version control

## Business Problems & Analysis

### 1. Ride Booking Performance Optimization

**Business Problem:**

The company wants to understand overall booking performance and identify where potential rides are being lost.

**Analysis Performed:**

- Analysed completed, cancelled, and incomplete bookings.
- Evaluated booking performance by vehicle type.
- Explored booking trends by month and time.

**Business Outcome:**

Identified periods and vehicle categories with weak booking performance to improve overall ride completion rates.

### 2. Revenue & Vehicle Profitability

**Business Problem:**

Different vehicle categories generate different levels of revenue, and the company wants to identify its best-performing segments.

**Analysis Performed:**

- Analysed revenue by vehicle type.
- Calculated average booking value for different vehicle categories.
- Compared revenue performance across vehicle segments.

**Business Outcome:**

Identified high-revenue vehicle categories and understood which segments contribute most to overall revenue.

### 3. Ride Cancellation Reduction

**Business Problem:**

Customer and driver cancellations result in lost booking opportunities and reduced operational efficiency.

**Analysis Performed:**

- Compared customer and driver cancellation rates.
- Identified the most common cancellation reasons.
- Analysed cancellation rates by vehicle type.

**Business Outcome:**

Identified the major reasons behind cancellations and developed strategies to reduce lost rides.

### 4. Location & Route Optimization

**Business Problem:**

Certain pickup locations and routes experience higher booking demand than others, creating opportunities to improve driver availability.

**Analysis Performed:**

- Identified the top pickup locations by booking volume.
- Identified the most popular drop locations.
- Analysed the most frequently used pickup-to-drop routes.
- Evaluated cancellation rates by pickup location.

**Business Outcome:**

Identified high-demand locations and problematic areas to improve driver allocation and operational efficiency.

### 5. Customer Experience Improvement

**Business Problem:**

Long waiting times and incomplete rides can negatively impact customer satisfaction.

**Analysis Performed:**

- Calculated average VTAT (Vehicle Time of Arrival) by vehicle type.
- Calculated average CTAT (Customer Time of Arrival) by vehicle type.
- Analysed customer ratings across vehicle categories.
- Investigated incomplete rides and their reasons.

**Business Outcome:**

Identified opportunities to reduce waiting times, minimize incomplete rides, and improve the overall customer experience.

## Key SQL Concepts Used

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (SUM, AVG, COUNT, MIN, MAX)
- Common Table Expressions (CTEs)
- Date and Time Functions
- Conditional Aggregations
- NULL Value Handling

## Project Structure

```text
uber-ride-booking-sql-analysis/
│
├── uber_ride_bookings.csv
│
├── sql_queries/
│   ├── Ride Booking Performance Optimization.sql
│   ├── Revenue & Vehicle Profitability.sql
│   ├── Ride Cancellation Reduction.sql
│   ├── Location & Route Optimization.sql
│   └── Customer Experience Improvement.sql
│
└── README.md
```

## How to Run This Project

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Create a new database for the Uber ride booking analysis.
4. Import the CSV dataset into MySQL.
5. Verify the table structure and column data types.
6. Open the SQL files inside the `sql_queries` folder.
7. Execute the queries in the recommended numerical order.
8. Review the query outputs to understand the business insights.

## Key Learnings

- Analysing large-scale real-world ride booking data.
- Writing SQL queries to solve practical business problems.
- Evaluating ride booking performance and operational efficiency.
- Analysing revenue contribution across vehicle categories.
- Identifying cancellation patterns and their underlying reasons.
- Exploring location-based demand and route performance.
- Evaluating waiting times and customer satisfaction.
- Converting raw data into meaningful business insights.

## Dataset Source

The dataset used in this project was obtained from Kaggle. [Click Here](https://www.kaggle.com/datasets/yashdevladdha/uber-ride-analytics-dashboard)

## Author

Rachit Rathore

* **GitHub:** [https://github.com/racoo7](https://github.com/racoo7)
* **LinkedIn:** [www.linkedin.com/in/racoo7](https://www.linkedin.com/in/racoo7/)
