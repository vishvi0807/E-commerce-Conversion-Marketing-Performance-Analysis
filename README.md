# E-commerce Conversion & Marketing Performance Analysis

An end-to-end data analytics project using Google Analytics 4, BigQuery SQL, and Power BI.

**Author:** Vishvi | Data Analyst Intern | Content Creator | Google Data Analytics Certified

## 1. Project Overview

This project analyses e-commerce website performance using the Google Analytics 4 (GA4) public sample e-commerce dataset available in Google BigQuery.

The objective is to understand how users discover products, interact with the website, move through the shopping journey, and complete purchases. I wanted to investigate customer behaviour, marketing performance, conversion drop-offs, revenue patterns, and product performance.

This is an independent portfolio case study based on a publicly available dataset. I approached it through a hypothetical business scenario to understand how a Data Analyst can use website activity data to answer business questions and support better decisions.

## 2. Business Problem

An e-commerce business wants to understand how its website is performing. The management team needs to know where visitors are coming from, how they interact with products, where they leave the shopping journey, and which products and marketing channels contribute to performance.

The analysis focuses on identifying these patterns and finding opportunities to improve website conversion, marketing decisions, and the overall shopping experience.

### Business Questions Answered

- How many total events and unique users are recorded?
- Which marketing sources and mediums generate the highest number of users?
- Which website events occur most frequently?
- Where do users drop off during the shopping journey?
- Which devices generate the most sessions and purchases?
- Which traffic groups have the highest session purchase rates?
- How much revenue is generated, and what is the average order value?
- Which products generate the highest revenue and sell the most units?
- How do purchase activity and revenue change over time?

## 3. Dataset

**Source:** Google BigQuery Public Dataset — GA4 Obfuscated Sample E-commerce Dataset

**Table:**

`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

**Analysis Period:** November 1, 2020 – January 31, 2021

The dataset contains GA4 website activity, including user identifiers, event names, device categories, traffic source information, e-commerce events, and product item data.

### Dataset Overview

| Dataset Attribute | Value |
|---|---:|
| Total Events | 4,219,132 |
| Total Users | 270,154 |
| Distinct Days | 92 |
| Purchase Events | 5,692 |

The dataset helped me investigate website engagement, product interactions, shopping funnel activity, marketing acquisition, and purchase performance.

**Dataset Documentation:**

https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset

## 4. Analytical Approach

I used Google BigQuery and SQL to explore the dataset and Power BI to present the analytical results through an interactive dashboard.

### SQL Concepts Used

- Aggregate functions: COUNT, SUM, AVG
- DISTINCT counts
- GROUP BY and ORDER BY
- Conditional aggregation
- Session-level analysis
- Funnel analysis
- Conversion rate calculations
- Nested and repeated data handling using UNNEST
- GA4 event parameter extraction
- Revenue and transaction analysis
- Product performance analysis
- Daily time-series analysis

### Power BI Dashboard

The dashboard presents website performance and analytical findings across three pages:

- **Overview:** Presents the main KPIs and overall website performance.
- **Analysis:** Explores marketing acquisition, device performance, shopping funnel activity, and product performance.
- **Insights:** Summarises key findings, business implications, and recommendations.

## 5. Key Performance Indicators

The following seven KPI cards establish the overall performance of the e-commerce website in the Power BI dashboard.

| Dashboard KPI | Result |
|---|---:|
| Total Revenue | $360,837 |
| Total Transactions | 4,452 |
| Total Users | 270,154 |
| Total Events | 4,219,132 |
| Purchase Events | 5,692 |
| Average Order Value (AOV) | $81.05 |
| Total Purchase Revenue | $362,165 |

### Additional Analytical Metrics

| Metric | Result |
|---|---:|
| Distinct Days | 92 |
| Product View Events | 386,068 |
| Add-to-Cart Events | 58,543 |
| Checkout Events | 38,757 |
| Unique Transactions | 4,452 |
| Transaction-Level Revenue | $360,837 |
| Purchase Event Revenue | $362,165 |

**Note:** Purchase event revenue and transaction-level revenue come from different query definitions. They differ by $1,328 and require reconciliation before being treated as one financial KPI.

## 6. Key Findings and Analysis

### 6.1 Overall Website Activity

The dataset recorded 4,295,584 events across 270,154 unique pseudonymous users over 92 distinct days.

This provided the starting point for understanding website activity and investigating how visitors interact with the e-commerce store.

| Metric | Result |
|---|---:|
| Total Events | 4,219,132 |
| Unique Users | 270,154 |
| Distinct Days | 92 |

**Key Insight:**

The website generated more than 4.21 million recorded events during the analysis period. These events provided the foundation for investigating user engagement, product interest, and purchase activity.

### 6.2 Marketing Acquisition Performance

Google / Organic generated the highest number of unique users among the reported source-medium groups.

| Source / Medium | Unique Users |
|---|---:|
| Google / Organic | 103,487 |
| Direct / None | 75,951 |
| Google / CPC | 15,527 |

**Key Insight:**

Google / Organic was the leading source-medium group by unique users, followed by Direct / None.

This gives the business a starting point for comparing acquisition performance. However, source-medium definitions and incomplete attribution values should be considered before making marketing investment decisions.

### 6.3 Website Event Distribution

The most frequently recorded website events were:

| Event Name | Event Count |
|---|---:|
| Page View | 1,350,428 |
| User Engagement | 1,058,721 |
| Scroll | 493,072 |
| View Item | 386,068 |
| Session Start | 354,970 |

**Key Insight:**

Page views and user engagement represented a substantial share of recorded website activity.

Product views were also frequent, providing a useful starting point for investigating how visitors move from browsing products to making purchases.

### 6.4 Shopping Funnel Analysis

I analysed unique sessions across four shopping funnel stages to understand how visitors progressed through the shopping journey.

| Funnel Stage | Unique Sessions |
|---|---:|
| Product View | 77,020 |
| Add to Cart | 15,188 |
| Begin Checkout | 11,106 |
| Purchase | 4,848 |

**Key Insight:**

The largest stage-to-stage drop-off occurred between product viewing and adding a product to the cart.

Only 19.72% of product-view sessions progressed to cart sessions.

This suggests an opportunity to investigate product-page effectiveness, pricing information, product availability, and the visibility of add-to-cart controls.

### 6.5 Device Performance

| Device Category | Total Sessions | Purchase Sessions | Purchase Rate |
|---|---:|---:|---:|
| Mobile | 143,185 | 1,995 | 1.39% |
| Desktop | 208,942 | 2,749 | 1.32% |
| Tablet | 8,002 | 104 | 1.30% |

**Key Insight:**

Desktop generated the highest number of sessions and purchase sessions, while mobile recorded the highest session purchase rate at 1.39%.

The differences between device purchase rates are relatively small, so further investigation would be needed before drawing strong conclusions about device experience.

### 6.6 Marketing Session Performance

The session-level marketing analysis showed differences in purchase rates across source-medium groups.

| Source / Medium | Sessions | Purchase Sessions | Purchase Rate |
|---|---:|---:|---:|
| Google / Organic | 112,678 | 1,250 | 1.11% |
| Direct / None | 83,459 | 1,079 | 1.29% |
| Google Merchandise Store / Referral | 28,849 | 585 | 2.03% |
| Google / CPC | 15,617 | 153 | 0.98% |
| (Data Deleted) / (Data Deleted) | 22,233 | 698 | 3.14% |

**Key Insight:**

The Google Merchandise Store referral group recorded a session purchase rate of 2.03%.

The (data deleted) / (data deleted) group recorded a higher rate of 3.14%, but its attribution information is incomplete. Therefore, it should not be treated as a reliable marketing source without further validation.

This analysis highlights why traffic volume and purchase rate should be considered together when evaluating acquisition performance.

### 6.7 Revenue and Transaction Analysis

The transaction-level analysis provided the following results:

| Metric | Result |
|---|---:|
| Unique Transactions | 4,452 |
| Transaction-Level Revenue | $360,837 |
| Average Order Value | $81.05 |

**Key Insight:**

The analysis recorded 4,452 unique transactions and $360,837 in transaction-level revenue.

The average order value was $81.05.

The transaction-level revenue differs from the purchase event revenue of $362,165. These metrics have different query definitions, so the difference needs to be investigated before final financial reporting.

### 6.8 Product Performance

The product analysis helped identify items generating higher revenue and items selling in larger quantities.

The highest-revenue product among the listed top 20 products was:

**Google Zip Hoodie F/C**

| Metric | Result |
|---|---:|
| Units Sold | 273 |
| Product Revenue | $13,788 |

Another notable product was Super G Unisex Joggers, which recorded 308 units sold among the listed top 20 products.

**Key Insight:**

The results show that the product generating the highest revenue is not necessarily the product selling the highest number of units.

This distinction is useful when evaluating product performance and planning merchandising activities.

### 6.9 Daily Purchase and Revenue Trends

Daily trend analysis was included to investigate changes in daily purchase activity and revenue over time.

The overall dataset covers November 1, 2020 – January 31, 2021. However, the Daily Revenue visual in the Power BI dashboard currently displays data from November 1, 2020 – December 20, 2020.

The visual is therefore labelled **Daily Revenue Trend (Partial Period)** to make its reporting coverage clear.

**Key Insight:**

Daily revenue and purchase activity can help identify changes in website performance and potential seasonal patterns.

However, the available daily trend visual does not cover the complete 92-day analysis period. The full reporting period needs to be validated before making comparisons about the overall highest- or lowest-performing day.

## 7. Business Recommendations

Based on the descriptive findings, I would suggest the business investigate the following opportunities.

### 7.1 Improve Product-Page Conversion

Only 19.72% of product-view sessions progressed to cart sessions.

Review product descriptions, images, pricing information, shipping details, product availability, and add-to-cart usability.

**Metric to monitor:** Product-view-to-cart conversion rate.

### 7.2 Review Checkout Performance

The checkout-to-purchase stage also showed a drop-off.

Investigate checkout steps, form usability, payment-related errors, shipping cost visibility, and device-specific checkout experiences.

**Metric to monitor:** Checkout-to-purchase conversion rate.

### 7.3 Improve Marketing Performance Monitoring

Compare traffic volume and purchase conversion across source-medium groups using clear attribution definitions.

Investigate incomplete attribution values before using them to evaluate individual marketing channels.

**Metrics to monitor:** Sessions, purchase sessions, session purchase rate, and revenue by acquisition group.

### 7.4 Investigate Device Experience

Mobile recorded the highest session purchase rate, while desktop generated the highest session and purchase volumes.

Compare landing pages, product browsing, and checkout experiences across devices to identify possible usability differences.

**Metric to monitor:** Session purchase rate by device category.

### 7.5 Use Product Performance for Merchandising

Google Zip Hoodie F/C generated the highest revenue among the listed top 20 products, while Super G Unisex Joggers recorded the highest unit sales in that group.

Review high-revenue products and high-volume products separately. Explore product placement, recommendations, and merchandising opportunities.

**Metrics to monitor:** Product revenue, units sold, and product conversion rate.

### 7.6 Monitor Daily Performance

Daily purchase activity and revenue should be monitored using the complete analysis period.

The current Daily Revenue visual covers only November 1 – December 20, 2020. The remaining dates should be loaded and validated before identifying full-period peak and low-performing days.

**Metrics to monitor:** Daily purchase events and daily revenue.

## 8. Dataset Attribution

**Dataset:** Google Analytics 4 Obfuscated Sample E-commerce Dataset

**Source:** Google BigQuery Public Dataset

**Documentation:** https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset

This project was completed independently for learning and portfolio development purposes.

## 9. My Thought Process

With my growing experience in Data Analytics, I realised that problem-solving is one of the most important skills a Data Analyst needs. I wanted to work on a project that would help me understand how businesses use website data to make decisions, so I picked E-commerce Conversion and Marketing Performance Analysis.

Most people assume that Data Analytics is all about numbers, queries, and dashboards. However, I wanted to approach this project from a business problem first. I started by understanding what an e-commerce business would want to know about its customers, website performance, marketing activities, and sales.

After that, I explored the GA4 sample dataset available in BigQuery and started writing SQL queries to answer the business questions. I worked on overall website activity, marketing acquisition, event distribution, shopping funnel analysis, device performance, transactions, and product revenue.

The most interesting part for me was the shopping funnel. I could see that the largest drop-off happened between product viewing and adding items to the cart. This helped me understand how raw website events can be translated into a business opportunity.

Moving forward, I used the query results to identify insights and develop recommendations. I also planned a Power BI dashboard to present the important metrics and findings in a more understandable way.

This project helped me practise SQL, understand GA4 event data, think from a business perspective, and communicate analytical findings. I have also learned that a good analysis is not just about finding the highest number or calculating a percentage. It is about understanding what the numbers mean, what they do not tell us, and what the business can investigate next.

I have included the important findings and my analytical approach in this project so that anyone exploring it can understand not only the results but also the thinking behind them.

If you would like to discuss this project or connect with me as I continue learning and growing in Data Analytics, feel free to connect!

---

## 10. Connect:

LinkedIn: www.linkedin.com/in/vishvi-vishvi-518046360

YouTube: https://youtube.com/@herbetterlife0807?si=b05mOzxeXaHSH0hF
