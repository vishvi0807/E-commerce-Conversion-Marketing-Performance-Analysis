# E-commerce Conversion & Marketing Performance Analysis

### An end-to-end data analytics project using Google Analytics 4, BigQuery SQL, and Power BI

## Project Overview

This project analyzes e-commerce website performance using the Google Analytics 4 (GA4) public sample e-commerce dataset available in BigQuery.

The objective is to understand how users discover products, interact with the website, progress through the shopping journey, and complete purchases. The analysis focuses on identifying customer behavior patterns, marketing performance, conversion drop-offs, revenue trends, and product-level performance.

Using 12 SQL analyses, the project translates raw event-level data into business insights and actionable recommendations. The findings are intended to support data-driven decisions related to website conversion, marketing acquisition, product merchandising, and customer experience.

## Business Problem

The e-commerce business needs to understand:

- How much website traffic and user activity is being generated?
- Which marketing sources and mediums attract the most users?
- Which website events occur most frequently?
- Where do users drop off during the shopping journey?
- Which devices generate the most sessions and purchases?
- Which traffic groups have the highest session purchase rates?
- How much revenue is generated, and what is the average order value?
- Which products generate the highest revenue and sell the most units?
- How do purchase activity and revenue change over time?

The analysis aims to identify performance patterns and opportunities for further investigation and improvement.

## Dataset

**Dataset:** Google Analytics 4 Obfuscated Sample E-commerce Dataset

**Source:** Google BigQuery Public Dataset

**Table:**

`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

**Analysis period:** November 1, 2020 – January 31, 2021

**Distinct days of activity:** 92

The dataset contains GA4 event-level website activity, including user identifiers, event names, device categories, traffic source information, e-commerce events, and product item data.

Dataset documentation:
https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset

## Tools & Technologies

- **SQL:** Business analysis, aggregation, grouping, ranking, conditional calculations, session-level analysis, and nested data extraction
- **Google BigQuery:** Cloud data querying and analysis
- **Power BI:** Interactive dashboard development and data visualization
- **Microsoft Excel / CSV:** Query output storage and data review
- **GitHub:** Project documentation, SQL files, and portfolio presentation

## Business Questions

The project answers 12 business questions:

1. How many total events and unique users are recorded, and over how many distinct days was website activity tracked?
2. Which marketing sources and mediums generate the highest number of unique users and website events?
3. Which events occur most frequently, and what does the event distribution reveal about customer behavior?
4. What does the raw GA4 event data look like across user activity, device categories, traffic sources, mediums, and purchase revenue?
5. What is the overall e-commerce performance in terms of product views, cart events, checkout events, completed purchases, and purchase revenue?
6. How many users visited the website, how many key shopping activities took place, and how much revenue was generated?
7. How many unique sessions reach each shopping funnel stage, and where does the largest drop-off occur?
8. Which marketing sources and mediums generate the most sessions, purchases, and the highest session purchase rates?
9. Which device category generates the most sessions and purchases, and which has the highest session purchase rate?
10. How many unique transactions occurred, what was the total transaction-level revenue, and what was the average order value?
11. Which products generate the highest revenue and sell the most units?
12. How do purchase events and daily revenue change over time?

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Events | 4,295,584 |
| Total Users | 270,154 |
| Distinct Days | 92 |
| Purchase Events | 5,692 |
| Product View Events | 386,068 |
| Add-to-Cart Events | 58,543 |
| Checkout Events | 38,757 |
| Purchase Event Revenue | $362,165 |
| Unique Transactions | 4,452 |
| Transaction-Level Revenue | $360,837 |
| Average Order Value | $81.05 |

*Note: The two revenue metrics use different query definitions and require reconciliation before being treated as a single financial KPI.*

## Key Findings

### 1. Website Traffic and User Activity

The dataset recorded 4.29 million events across 270,154 distinct pseudonymous users and 92 distinct days.

This establishes the baseline for evaluating user engagement, shopping activity, and purchase conversion.

### 2. Marketing Acquisition Performance

Google organic was the leading source-medium group by unique users in the event-level acquisition analysis.

- Google / Organic: 103,487 unique users
- Direct / None: 75,951 unique users
- Google / CPC: 15,527 unique users

The analysis provides a basis for comparing acquisition groups. Attribution definitions should be considered when interpreting results.

### 3. Website Event Distribution

The most frequent events included:

- Page View: 1,350,428
- User Engagement: 1,058,721
- Scroll: 493,072
- View Item: 386,068
- Session Start: 354,970

Page views and user engagement represent a substantial share of recorded website activity.

### 4. Shopping Funnel Analysis

| Funnel Stage | Sessions |
|---|---:|
| Product View | 77,020 |
| Add to Cart | 15,188 |
| Begin Checkout | 11,106 |
| Purchase | 4,848 |

The largest stage-to-stage drop-off occurred between product viewing and cart addition.

Approximately 19.72% of product-view sessions progressed to cart sessions. This represents an opportunity to investigate product-page effectiveness, pricing information, availability, and add-to-cart usability.

### 5. Device Performance

| Device | Total Sessions | Purchase Sessions | Purchase Rate |
|---|---:|---:|---:|
| Mobile | 143,185 | 1,995 | 1.39% |
| Desktop | 208,942 | 2,749 | 1.32% |
| Tablet | 8,002 | 104 | 1.30% |

Desktop generated the largest number of sessions and purchase sessions, while mobile had the highest session purchase rate among the three device categories.

The rate differences are small and should be interpreted carefully.

### 6. Marketing Session Performance

The Google Merchandise Store referral group recorded a session purchase rate of 2.03% in the supplied analysis.

The `(data deleted) / (data deleted)` group recorded a rate of 3.14%, but this group has incomplete attribution information and should not be treated as a reliable marketing source without further validation.

### 7. Revenue and Transaction Analysis

The transaction-level analysis reported:

- Total Transactions: 4,452
- Total Transaction Revenue: $360,837
- Average Order Value: $81.05

The difference between transaction-level revenue and purchase event revenue should be investigated before final financial reporting.

### 8. Product Performance

The highest-revenue product among the listed top 20 products was:

**Google Zip Hoodie F/C**

- Units Sold: 273
- Product Revenue: $13,788

Super G Unisex Joggers recorded the highest units sold among the listed top 20 products, with 308 units.

This highlights the distinction between products that generate high revenue and products that sell in higher quantities.

### 9. Daily Trends

Daily purchase events and revenue fluctuated throughout the analysis period.

Daily trend analysis can help identify high-performing periods, unusual changes, and potential seasonal patterns. Additional investigation would be required to explain the causes of these fluctuations.

## Business Recommendations

### 1. Investigate Product-Page Conversion

The largest observed funnel drop-off was between product viewing and cart addition.

Recommended investigation:
- Review product descriptions and images.
- Check the visibility and usability of add-to-cart controls.
- Examine pricing and shipping information.
- Review product availability.
- Compare product-page performance across devices.

**Metric to monitor:** Product-view-to-cart conversion rate.

### 2. Review Checkout Performance

The checkout-to-purchase stage showed a substantial drop-off.

Recommended investigation:
- Review checkout steps.
- Evaluate form usability.
- Examine payment-related errors if available.
- Review shipping cost visibility.
- Analyze checkout behavior by device.

**Metric to monitor:** Checkout-to-purchase conversion rate.

### 3. Monitor Marketing Acquisition

Evaluate marketing source-medium groups using clear attribution definitions.

Recommended investigation:
- Compare traffic volume and purchase conversion.
- Review source-medium groups with missing attribution.
- Investigate the quality of organic, paid, direct, and referral traffic.

**Metrics to monitor:** Sessions, purchase sessions, session purchase rate, and revenue by acquisition group.

### 4. Investigate Device Experience

Mobile had the highest session purchase rate in the supplied results, while desktop generated the highest session and purchase volumes.

Recommended investigation:
- Review device-specific landing pages.
- Compare checkout completion.
- Evaluate user experience on mobile and desktop.
- Investigate differences by acquisition source.

**Metric to monitor:** Session purchase rate by device.

### 5. Use Product Performance for Merchandising

Analyze top products by revenue and units sold.

Recommended investigation:
- Review high-revenue products.
- Compare units sold and revenue contribution.
- Explore product recommendations and merchandising placement.
- Investigate product-level conversion if product impression and purchase data are available.

**Metrics to monitor:** Product revenue, units sold, and product conversion rate.

## Dashboard

The planned dashboard consists of three pages:

### Page 1 — Overview
- KPI cards
- Website traffic and user activity
- Shopping funnel overview
- Daily revenue trend
- Acquisition and device overview

### Page 2 — Analysis
- Event distribution
- Marketing source-medium performance
- Device performance
- Top 20 products by revenue
- Daily purchase and revenue analysis

### Page 3 — Insights & Recommendations
- Key analytical findings
- Business opportunities
- Recommended actions
- Supporting metrics and KPI monitoring

## SQL Skills Demonstrated

- Aggregate functions: `COUNT`, `SUM`, `AVG`
- Distinct counts
- `GROUP BY`
- `ORDER BY`
- Conditional aggregation
- Session-level analysis
- Funnel analysis
- Conversion rate calculations
- Nested and repeated data handling using `UNNEST`
- GA4 event parameter extraction
- Revenue and transaction analysis
- Product performance analysis
- Daily time-series analysis

## Project Structure

```text
E-commerce-Conversion-Marketing-Analysis/
│
├── SQL/
│   ├── Ques 1.sql
│   ├── Ques 2.sql
│   ├── Ques 3.sql
│   ├── Ques 4.sql
│   ├── Ques 5.sql
│   ├── Ques 6.sql
│   ├── Ques 7.sql
│   ├── Ques 8.sql
│   ├── Ques 9.sql
│   ├── Ques 10.sql
│   ├── Ques 11.sql
│   └── Ques 12.sql
│
├── Data/
│   └── Query_Results/
│       ├── overall_kpis.csv
│       ├── event_distribution.csv
│       ├── marketing_performance.csv
│       ├── funnel_analysis.csv
│       ├── device_performance.csv
│       ├── revenue_analysis.csv
│       ├── product_performance.csv
│       └── daily_trend.csv
│
├── Dashboard/
│   └── Ecommerce_Performance_Dashboard.pbix
│
├── Screenshots/
│   ├── overview.png
│   ├── analysis.png
│   └── recommendations.png
│
└── README.md
```

*Update this structure to match the files actually included in the repository.*

## Limitations

- The dataset is a public sample and does not represent live company data.
- User identifiers are pseudonymous.
- Attribution values may contain incomplete or obfuscated information.
- Event-level and session-level metrics are not interchangeable.
- Event presence alone does not prove the chronological order of funnel steps.
- Revenue metrics require consistent definitions and reconciliation.
- Observational data identifies patterns, not causal relationships.
- Recommendations are proposed opportunities for investigation, not proven solutions.

## Conclusion

This project demonstrates an end-to-end analytical workflow using GA4 event data and BigQuery SQL.

The analysis investigates website activity, acquisition performance, user behavior, shopping funnel conversion, device performance, revenue, product sales, and daily trends.

The key opportunity identified is the product-view-to-cart transition, where the largest funnel drop-off occurred. Additional opportunities include reviewing checkout performance, marketing attribution, device experience, and product merchandising.

The project demonstrates the ability to translate business questions into SQL analysis, interpret data, identify potential opportunities, and communicate findings through a business-focused dashboard.

## Skills & Learning Outcomes

- Business problem framing
- Analytical thinking
- SQL querying in BigQuery
- GA4 event data analysis
- E-commerce KPI analysis
- Conversion funnel analysis
- Marketing performance analysis
- Revenue and product analysis
- Data visualization in Power BI
- Business insight communication
- Data-driven recommendations

## Author

Data Analytics Portfolio Project

**Tools:** Google BigQuery | SQL | Power BI | GitHub

