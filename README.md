<img width="1200" height="800" alt="air" src="https://github.com/user-attachments/assets/8f49788c-224a-4402-999f-63c05d387c77" />


cat > README.md <<'EOF'
# Airbnb Open Data Analysis
### Pricing, Location and Host Performance Analysis

![Airbnb Dashboard](images/air.jpeg)

## Project Overview

This project explores Airbnb listing data to understand pricing patterns, location distribution, room types, availability and host performance.

The goal is to demonstrate an end-to-end data analytics workflow using Python, SQL and Tableau.

## Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- SQLite
- SQL
- Tableau Public

## Project Workflow

### 1. Data Cleaning
- Inspected the original dataset.
- Handled missing values.
- Checked for duplicate records.
- Prepared a cleaned dataset for analysis.

### 2. Exploratory Data Analysis
- Analysed Airbnb listings by neighbourhood and borough.
- Compared prices across locations.
- Examined room type distribution.
- Investigated reviews and availability.
- Explored host listing information.

### 3. SQL Analysis

Used SQLite to investigate:
- Listing distribution by neighbourhood.
- Average prices by borough.
- Room type performance.
- Host listing counts.
- Reviews and availability.
- Instant booking and cancellation policies.

### 4. Tableau Dashboard

Created an interactive dashboard featuring:
- Total listings.
- Average listing price.
- Average reviews.
- Listings by borough.
- Average price by borough.
- Room type distribution.
- Average price by room type.
- Availability by borough.

## Tableau Dashboard

[View the Interactive Airbnb Dashboard](https://public.tableau.com/app/profile/meshack.lempayan/viz/AirbnbOpenDataAnalysis/Dashboard1)

## Repository Structure

```text
airbnb-open-data-analysis/
├── data/
│   └── airbnb_cleaned_final.csv
├── notebooks/
│   ├── Airbnb.ipynb
│   └── Airbnb2.ipynb
├── sql/
│   └── airbnb_analysis.sql
├── images/
│   └── air.jpeg
├── reports/
├── .gitignore
└── README.md