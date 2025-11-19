tableextension 50502 "Customer Ledger Entry Ext SOC" extends "Cust. Ledger Entry"
{
    // Extends the Customer Ledger Entry table with expired days calculation

    /// <summary>
    /// Calculates the number of days a customer ledger entry is expired.
    /// </summary>
    internal procedure GetNumberOfDaysExpiredSOC(): Integer
    var
        DaysExpired: Integer;
    begin
        if Today() > Rec."Due Date" then
            DaysExpired := Abs(Today() - Rec."Due Date")
        else
            DaysExpired := 0;
        exit(DaysExpired);
    end;
}
