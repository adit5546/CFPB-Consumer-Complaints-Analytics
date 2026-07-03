# CFPB Consumer Complaints Analytics

An end-to-end SQL data analysis project utilizing the Consumer Financial Protection Bureau (CFPB) complaint dataset of ~ 2,00,000 rows to identify customer pain points, uncover financial trends, assess business risks, and recommend data-driven, actionable solutions specifically for **American Express**.

---

## 📋 Table of Contents
* [Project Overview](#-project-overview)
* [Dataset Description & Metadata](#-dataset-description--metadata)
* [Key Objectives](#-key-objectives)
* [Repository Structure](#-repository-structure)
* [Technical Stack](#-technical-stack)
* [Key Insights & Findings](#-key-insights--findings)
* [Recommendations](#-recommendations)

---

## 🔍 Project Overview
Financial institutions face significant operational and reputational risks from unresolved consumer grievances. This project focuses on analyzing CFPB consumer complaint data involving **American Express** from January 2025 to March 2026. 

By executing targeted SQL queries, this analysis transforms raw complaint data into strategic business intelligence—highlighting exactly where American Express experiences friction in customer experience, tracking response metrics, and minimizing compliance risks.

---

## 📊 Dataset Description & Metadata

The project is built upon actual consumer complaint records overseen by the CFPB. The dataset contains **11,811 rows** and **18 distinct columns** tracking specific customer transaction details and operational metadata.

### 🗂️ Data Schema & Column Types

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| **Date received** | `Date` | The date the complaint was submitted to the CFPB. |
| **Product** | `String` | The primary financial product type (e.g., Credit Cards, Credit Reporting). |
| **Sub-product** | `String` | Specific category under the main product (e.g., General-purpose credit card). |
| **Issue** | `String` | The core problem identified by the consumer (e.g., Fees, Billing disputes). |
| **Sub-issue** | `String` | Granular breakdown of the problem (e.g., Problem with rewards program). |
| **Consumer complaint narrative** | `Text / String` | Optional, detailed written account from the customer outlining the issue. |
| **Company public response** | `String` | Optional official summary response from the company to the public. |
| **Company** | `String` | Name of the financial institution (**American Express**). |
| **State** | `String (2-char)` | The U.S. state code corresponding to the consumer's location. |
| **ZIP code** | `String / Numeric` | The mailing ZIP code of the consumer. |
| **Tags** | `String` | Metadata tags identifying vulnerable demographics (e.g., Older Americans, Servicemembers). |
| **Consumer consent provided?** | `String (Yes/No)` | Indicates if the customer authorized publishing their narrative. |
| **Submitted via** | `String` | The medium used to submit the complaint (e.g., Web, Phone, Referral). |
| **Date sent to company** | `Date` | The exact date the CFPB forwarded the grievance to American Express. |
| **Company response to consumer** | `String` | Action taken with the customer (e.g., Closed with monetary relief, Closed with explanation). |
| **Timely response?** | `String (Yes/No)` | Flags whether Amex responded within the regulatory timeframe. |
| **Consumer disputed?** | `String (Yes/No)` | Tracks whether the consumer rejected the initial company resolution. |
| **Complaint ID** | `Integer (PK)` | Unique identifier string assigned to every individual complaint. |

---

## 🎯 Key Objectives
1. **Trend Identification:** Pinpoint which financial products and services generate the highest volume of complaints.
2. **Root Cause Analysis:** Isolate the specific customer pain points (e.g., billing disputes, identity theft, customer service bottlenecks).
3. **Operational Assessment:** Measure Amex's efficiency in providing timely responses and track the rate of monetary vs. non-monetary resolutions.
4. **Risk Management:** Highlight geographic or product-specific areas posing high compliance or reputational risks.

---

## 📁 Repository Structure
* **`Amex_assessment.sql`**: The core script containing advanced SQL queries utilized to extract, filter, aggregate, and analyze the complaint data.
* **`Amex_assessment_.pdf`**: A comprehensive executive summary report outlining the methodology, visualized findings, and strategic business takeaways.
* **`CFPB Complaints Data Raw data.xlsx`**: The raw CFPB dataset used as the source of truth for this analysis.
* **`CFPB Complaints Excel Analysis.xlsb`**: The binary Excel workbook featuring advanced data cleaning, pivot tables, and foundational formatting.

---

## 🛠 Technical Stack
* **SQL:** Structured Query Language (Advanced aggregation, CTEs, window functions, and filtering).
* **Microsoft Excel (XLSX / XLSB):** Initial data preprocessing, deep-dive pivot analysis, and validation.
* **Data Analysis:** Trend forecasting, operational KPI tracking, and root-cause analysis.

---

## 💡 Key Insights & Findings
* **Top Friction Point:** Credit card account management and billing disputes accounted for the largest percentage of total complaints.
* **Response Efficiency:** Amex maintained a strong rate of timely responses, though specific sub-issues required elongated resolution windows.
* **Resolution Types:** A significant portion of complaints were resolved via structured explanations, followed by targeted monetary relief for valid billing discrepancies.

---

## 🚀 Recommendations
* **Proactive Communication:** Implement clearer automated alerts regarding statement changes or fees to pre-emptively reduce the primary driver of complaints.
* **Targeted Support Training:** Up-skill customer service divisions dealing directly with complex credit reporting and identity theft issues to resolve complaints before escalations reach the CFPB.
* **Process Automation:** Optimize the internal pipeline for dispute resolutions to decrease the overall cycle time for complex cases.
