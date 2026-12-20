# 📊 HR & Payroll Analytics + Data Quality Audit (Power BI Project)

> **Training Project — IICS Institute, New Delhi**  
> Built during my **Full Stack Data Scientist & MIS Training at IICS (Indian Institute of Computer Science)** to demonstrate **Power Query ETL data cleaning, Star-Schema data modelling, DAX KPI design, and executive HR/Payroll reporting**.

![Power BI HR Payroll Dashboard](powerbi_hr_payroll_dashboard.png)

---

## 📌 Business Context & Why ETL Mattered
While analyzing raw employee master and monthly payroll spreadsheets from training, I discovered **critical formula and data-entry errors** that would have overpaid salaries and broken totals if loaded blindly into a BI tool:
1. **300% HRA Formula Typo:** 4 employees in the `Basic ≤ ₹1,000` slab had HRA calculated at **300% of Basic** instead of **30%**, inflating gross payroll by **₹10,020**.
2. **Non-Numeric Text in Deduction Column:** Employee #1 had `"B"` typed inside the numeric `G.I. Premium` column, plus a blank HRA value — breaking spreadsheet `SUM` formulas.
3. **Misaligned Column Headers in Master Sheet:** Office location and home city columns required standardization and trimming in ETL.

Using **Power Query (ETL)** rules, I cleaned and standardized the tables into a **Star Schema** (`dim_employees` + `fact_payroll_audited` + `data_quality_audit_log`) and wrote **DAX measures** to track both payroll KPIs and data-quality pass rates.

---

## 🛠️ Tech Stack & Power BI Skills Demonstrated
- **ETL / Data Prep:** Power Query (`M`), Data Type Enforcement, Exception Logging, Tiered Policy Recalculation
- **Data Modelling:** Star Schema (`1:*` relationship between `dim_employees` and `fact_payroll_audited`)
- **DAX Measures:** `CALCULATE`, `DIVIDE`, `DISTINCTCOUNT`, `ALL` (for `Dept Payroll Share %`, `Payroll Overpayment Prevented`, `Data Quality Pass Rate %`)
- **Dashboard Design:** Executive KPI cards, Department payroll distribution, Raw vs Audited variance visual, Exception audit table

---

## 📈 Key Metrics (Audited Payroll)

| KPI | Value |
|---|---|
| **Total Active Employees** | 20 (across 4 Departments, Gurgaon office) |
| **Raw Unaudited Gross Payroll** | ₹78,146.85 |
| **Audited Gross Payroll** | ₹68,126.85 |
| **Overpayment Prevented by ETL Audit** | **₹10,020.00** *(6 employee records corrected)* |
| **Total Statutory Deductions (PF + ESIC + GI)** | ₹4,922.93 |
| **Total Net Salary Payout** | **₹63,203.92** |

---

## 📂 Repository Structure
```text
├── powerbi_hr_payroll_dashboard.png   # Executive Power BI report snapshot
├── dim_employees.csv                  # Cleaned Employee Master dimension table (20 rows)
├── fact_payroll_audited.csv           # Audited Payroll fact table with Raw vs Fixed columns
├── data_quality_audit_log.csv         # Cell-level log of payroll anomalies caught in ETL
├── dax_measures.dax                   # Complete DAX measures for KPIs & variance analysis
├── power_query_etl.pq                 # Power Query (M) transformation script
├── POWERBI_BUILD_GUIDE.md             # 5-minute guide to load the model in Power BI Desktop
└── README.md                          # Project documentation
```

---

## 👤 Author
**Vikas Singh** — *Aspiring Data Analyst & Data Scientist (Fresher)*  
- 🎓 Training: Full Stack Data Scientist & MIS Program — **IICS Institute, New Delhi**  
- 🔗 LinkedIn: [linkedin.com/in/vikas-singh-data](https://www.linkedin.com/in/vikas-singh-data/)  
- 📧 Email: vikasoberoi171@gmail.com
