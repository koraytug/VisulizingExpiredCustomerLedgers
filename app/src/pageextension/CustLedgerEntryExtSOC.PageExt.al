pageextension 50510 CustLedgerEntryExtSOC extends "Customer Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            field(NumberOfDaysExpiredSOC; NumberOfDaysExpired)
            {
                ApplicationArea = All;
                Caption = 'Number of Days Expired';
                Editable = false;
                StyleExpr = DaysExpiredStyle;
                ToolTip = 'The number of days this entry is expired, based upon Due Date and today.';
            }
        }
    }

    views
    {
        addfirst
        {
            view("Open Entries")
            {
                Caption = 'Open Entries';
                Filters = where(Open = const(true));
                OrderBy = ascending("Due Date");
                SharedLayout = false;

                layout
                {
                    movefirst(Control1; NumberOfDaysExpiredSOC)
                    moveafter(NumberOfDaysExpiredSOC; "Due Date")
                }
            }
        }
    }

    var
        ThresholdSetup: Record "Threshold Setup SOC";
        NumberOfDaysExpired: Integer;
        DaysExpiredStyle: Text;

    trigger OnOpenPage()
    begin
        if not ThresholdSetup.Get('DEFAULT') then begin
            ShowThresholdSetupNotification();
            CurrPage.Update();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        NumberOfDaysExpired := Rec.GetNumberOfDaysExpiredSOC();
        case NumberOfDaysExpired of
            ThresholdSetup."Threshold 1 Value" .. ThresholdSetup."Threshold 2 Value":
                DaysExpiredStyle := Format(ThresholdSetup."Threshold 1 Style");
            ThresholdSetup."Threshold 2 Value" .. 99999:
                DaysExpiredStyle := Format(ThresholdSetup."Threshold 2 Style");
            else
                DaysExpiredStyle := 'None';
        end;
    end;

    local procedure ShowThresholdSetupNotification()
    var
        ThresholdSetupNotification: Notification;
        ActionLbl: Label 'Click here to run the ThresholdSetup';
        MsgLbl: Label 'You need to run the Threshold Setup:';
    begin
        ThresholdSetupNotification.Message(MsgLbl);
        ThresholdSetupNotification.AddAction(ActionLbl, Codeunit::"Threshold Setup Management SOC", 'RunThresholdSetup');
        ThresholdSetupNotification.Send();
    end;
}