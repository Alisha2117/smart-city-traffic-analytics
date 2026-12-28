# Smart City Traffic Analytics

## Explore the data

Download [report.html](report.html) and open it in a browser. Choose a year to compare hourly traffic. We count each timestamp once because several weather descriptions can refer to the same measurement. The 48,187 records represent 40,575 distinct timestamps. Run `.read traffic.sql` in DuckDB from the repository root to check for conflicting measurements and compute hourly means and 95th percentiles.

## Project Overview

Smart City Traffic Analytics is an end-to-end data analytics project that analyzes traffic congestion patterns using Python, SQL, and Power BI. The project focuses on identifying peak traffic hours, weather impacts, monthly trends, and traffic distribution to support smarter urban traffic management.

## Business Problem

Urban traffic congestion causes delays, increased fuel consumption, and environmental pollution.

This project helps answer questions such as:

- What are the busiest traffic hours?
- How does weather affect traffic?
- Which months experience the highest congestion?
- What is the difference between weekday and weekend traffic?
- Which weather conditions lead to maximum traffic volume?


## Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- MySQL
- Power BI
- Jupyter Notebook


## Project Structure

```
Smart_City_Traffic_Analytics
│
├── data
│   ├── raw
│   └── cleaned
│
├── notebooks
│   ├── 01_Data_Cleaning.ipynb
│   └── 02_EDA.ipynb
│
├── sql
│   └── Traffic_Analytics_SQL_Analysis.sql
│
├── powerbi
│   └── Smart_City_Traffic_Dashboard.pbix
│
├── images
│
├── README.md
│
└── requirements.txt
```


## Project Workflow

Raw Dataset

↓

Data Cleaning (Python)

↓

Feature Engineering

↓

Exploratory Data Analysis

↓

SQL Business Analysis

↓

Power BI Dashboard

↓

Business Insights


## Dashboard Pages

### Executive Dashboard

- Total Traffic
- Average Traffic
- Highest Traffic
- Lowest Traffic
- Average Temperature
- Total Records

### Traffic Analysis

- Average Traffic by Hour
- Traffic by Day
- Peak vs Off-Peak Analysis
- Weekend vs Weekday
- Top 5 Busiest Hours

### Weather Analysis

- Weather-wise Traffic
- Rainfall Impact
- Temperature vs Traffic
- Cloud Coverage Analysis


## Key Insights

- Peak traffic occurs during morning and evening commuting hours.
- Weather conditions significantly influence traffic volume.
- Weekday traffic is generally higher than weekend traffic.
- Certain months consistently experience higher congestion.
- Cloud cover and rainfall impact traffic movement.


## Skills Demonstrated

- Data Cleaning
- Data Analysis
- Feature Engineering
- SQL Query Writing
- Business Intelligence
- Dashboard Development
- KPI Reporting
- Data Visualization


## Author

**Benazir Parween**

Aspiring Data Analyst
