page 50500 "Threshold Setup SOC"
{
    ApplicationArea = All;
    Caption = 'Threshold Setup';
    DeleteAllowed = false;
    InherentPermissions = X;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Threshold Setup SOC";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Threshold 1 Value"; Rec."Threshold 1 Value")
                {
                    ApplicationArea = All;
                    Caption = 'Threshold 1 Value';
                    ToolTip = 'Specifies the value for the first threshold.';
                }
                field("Threshold 1 Style"; Rec."Threshold 1 Style")
                {
                    ApplicationArea = All;
                    Caption = 'Threshold 1 Style';
                    ToolTip = 'Specifies the style for the first threshold.';
                }
                field("Threshold 2 Value"; Rec."Threshold 2 Value")
                {
                    ApplicationArea = All;
                    Caption = 'Threshold 2 Value';
                    ToolTip = 'Specifies the value for the second threshold.';
                }
                field("Threshold 2 Style"; Rec."Threshold 2 Style")
                {
                    ApplicationArea = All;
                    Caption = 'Threshold 2 Style';
                    ToolTip = 'Specifies the style for the second threshold.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
    }

    trigger OnOpenPage()
    var
        ThresholdSetupRec: Record "Threshold Setup SOC";
    begin
        if not ThresholdSetupRec.Get('DEFAULT') then begin
            ThresholdSetupRec.Init();
            ThresholdSetupRec."Primary Key" := 'DEFAULT';
            ThresholdSetupRec.Insert(true);
        end;
    end;
}
