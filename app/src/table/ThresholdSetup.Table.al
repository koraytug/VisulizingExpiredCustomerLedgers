table 50500 "Threshold Setup SOC"
{
    Caption = 'Threshold Setup';
    DataClassification = CustomerContent;
    InherentPermissions = X;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = CustomerContent;
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for the threshold setup.';
        }
        field(2; "Threshold 1 Value"; Integer)
        {
            Caption = 'Threshold 1 Value';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the value for the first threshold.';
        }
        field(3; "Threshold 2 Value"; Integer)
        {
            Caption = 'Threshold 2 Value';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the value for the second threshold.';

        }
        field(4; "Threshold 1 Style"; Enum "StyleType SOC")
        {
            Caption = 'Threshold 1 Style';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the style for the first threshold.';
        }
        field(5; "Threshold 2 Style"; Enum "StyleType SOC")
        {
            Caption = 'Threshold 2 Style';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the style for the second threshold.';
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }


}
