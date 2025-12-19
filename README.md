# Netflix-Project-SQL

Netflix 2025 Database Project
📌 Project Overview
This project involves the design and implementation of a database named netflix_2025_db, specifically structured to track upcoming movie releases for the year 2025 and manage user subscription data. The goal of this repository is to demonstrate how SQL can be used to handle high-volume streaming data, maintain data quality through constraints, and perform analytical queries for business insights.

🏗️ Database Architecture
The database consists of two primary tables designed with specific data integrity rules:

movies: Stores details for 2025 releases, including Genre, Language, Industry (e.g., Marvel, Disney, Bollywood), and Duration.

Constraints: Includes a CHECK constraint to ensure only movies from the year 2025 are entered and that ratings do not exceed 10.0.

users: Manages global subscriber information including Country, Plan Type (Premium, Standard, Basic), and Signup Date.

Constraints: Enforces a UNIQUE KEY on email addresses to prevent duplicate accounts.

🛠️ SQL Techniques & Features
This project showcases a variety of SQL operations:

Data Population: Comprehensive INSERT statements for a diverse catalog of movies ranging from Hollywood blockbusters to Bollywood hits.

Pattern Matching: Using LIKE operators to filter titles (e.g., titles starting with "S" or containing "Man") and validate email domains.

Aggregation & Analytics: Utilizing GROUP BY and COUNT to determine market share by industry and user distribution by country.

Data Transformation: Implementing ROUND() and AVG() to calculate the average rating per genre for content performance analysis.

Advanced Filtering: Temporal queries using YEAR() to isolate specific signup cohorts (e.g., the Class of 2024).

📊 Business Insights Extracted
The included SQL script provides ready-to-use queries for:

Content Analysis: Identifying the longest movies in the catalog and the top-rated films.

Market Demographics: Counting total users per country and identifying regional preferences.

Subscription Trends: Breaking down the user base by plan_type to understand revenue streams.

Genre Performance: Comparing average ratings across different genres like Action, Animation, and Horror.

🚀 Getting Started
Download the task 2.sql file.

Import and run the script in your preferred MySQL environment.

Explore the data using the predefined query section at the bottom of the script.
