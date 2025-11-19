permissionset 50520 "VE Cust. Ledgers SOC"
{
    Caption = 'VE Customer Ledgers', MaxLength = 30;
    Permissions =
        tabledata "Threshold Setup SOC" = RIMD,
        tabledata "Cust. Ledger Entry" = R,
        page "Threshold Setup SOC" = X,
        page "Customer Ledger Entries" = X;
}