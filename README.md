COVID-19 Global Impact Dashboard

An end-to-end data analysis project exploring global COVID-19 cases, deaths, and vaccinations using SQL Server for data analysis and Power BI for visualization.

Overview

This project analyzes the "Our World in Data" COVID-19 dataset (cases, deaths, and vaccinations from 2020–2021) to answer real business-style questions about the pandemic's global impact, following a structured workflow: SQL analysis → Power BI dashboard.

Tools Used


SQL Server / — data querying, joins, CTEs, window functions
Power BI — data modeling, DAX measures, dashboard design
DAX — custom measures for global KPIs


Business Questions Answered


What is the global death percentage from COVID-19?
Which countries have the highest infection rate relative to population?
Which countries and continents have the highest total death counts?
How does the rolling vaccination rate compare to population growth over time?
What is the daily trend of new cases and deaths globally?


SQL Highlights


Used window functions (SUM() OVER (PARTITION BY ...)) to calculate rolling vaccination totals per country
Built a CTE to calculate vaccination percentage of population
Used JOINs to combine the CovidDeaths and CovidVaccinations tables on location and date
Applied aggregate functions (MAX, SUM) with GROUP BY to compare countries and continents


See the full queries in sql/covid_analysis.sql.

Dashboard Features


KPI Cards — Total Global Cases, Total Global Deaths, Global Death %, Total Global Vaccinations
Top 10 Countries by Deaths — horizontal bar chart
COVID-19 Daily Trend (2020–2021) — line chart showing daily new cases and deaths over time
Country view — geographic reference map


 Repository Structure

covid19-dashboard/
├── README.md
├── sql/
│   └── covid_analysis.sql
├── powerbi/
│   └── COVID19_Dashboard.pbix
└── images/
    └── dashboard_screenshot.png

 What I Learned


Writing efficient SQL queries using CTEs and window functions for cumulative calculations
Connecting Power BI directly to SQL Server and building a relational data model
Writing DAX measures to calculate global aggregates correctly across multiple rows per location
Designing a clean, business-ready dashboard layout with consistent styling


Data Source

Our World in Data — COVID-19 Dataset

