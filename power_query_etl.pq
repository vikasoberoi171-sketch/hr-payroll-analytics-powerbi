// ============================================================================
// Power Query (M) ETL Script — Cleaning Raw Payroll Sheet Before Modelling
// Author: Vikas Singh | IICS Institute Training Project
// ============================================================================
let
    Source = Csv.Document(File.Contents("fact_payroll_audited.csv"), [Delimiter=",", Columns=17, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TypedColumns = Table.TransformColumnTypes(PromotedHeaders, {
        {"EMP_KEY", Int64.Type},
        {"PAY_MONTH", type date},
        {"BASIC_SALARY", Currency.Type},
        {"AUDITED_HRA", Currency.Type},
        {"DA", Currency.Type},
        {"CONVEYANCE", Currency.Type},
        {"ENTERTAINMENT", Currency.Type},
        {"AUDITED_GROSS_SALARY", Currency.Type},
        {"TOTAL_DEDUCTIONS", Currency.Type},
        {"NET_SALARY", Currency.Type},
        {"AUDIT_STATUS", type text}
    })
in
    TypedColumns
