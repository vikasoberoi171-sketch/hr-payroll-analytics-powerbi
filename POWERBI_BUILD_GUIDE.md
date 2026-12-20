# 🛠️ Reproducing the Report in Power BI Desktop (5-Minute Setup)

Because Power BI `.pbix` files store compressed binary mashups, this repository publishes the **clean Star-Schema CSV tables, Power Query (M) ETL script, and DAX measures** in plain text so reviewers can inspect every formula directly on GitHub and load them into Power BI Desktop in minutes:

1. Open **Power BI Desktop** → **Get Data → Text/CSV** and load:
   - `dim_employees.csv`
   - `fact_payroll_audited.csv`
   - `data_quality_audit_log.csv`
2. In **Model View**, verify the `1 : *` relationship:
   - `dim_employees[EMP_KEY]` → `fact_payroll_audited[EMP_KEY]`
   - `dim_employees[EMP_KEY]` → `data_quality_audit_log[EMP_KEY]`
3. Create a dedicated `_Measures` table and paste the formulas from [`dax_measures.dax`](dax_measures.dax).
4. Add the 4 KPI cards (`Headcount`, `Total Audited Gross Payroll`, `Total Net Payroll`, `Payroll Overpayment Prevented`) and department/audit visuals matching `powerbi_hr_payroll_dashboard.png`.
