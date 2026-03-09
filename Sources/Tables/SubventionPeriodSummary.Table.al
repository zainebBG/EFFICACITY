table 50103 "Subvention Period Summary"
{
    DataClassification = ToBeClassified;
    Caption = 'Subvention Period Summary';


    fields
    {
        field(1; "Subvention No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Subvention No.';
        }

        field(2; "Period No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Period No.';
        }

        field(3; "Scheduled Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Scheduled Amount';
        }

        field(4; "Received Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Received Amount';
        }

        field(5; "Budgeted Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Budgeted Amount';
        }
        field(6; "Consumed Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Consumed Amount';
        }
        field(7; "Remaining Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Remaining Amount';
        }
    }

    keys
    {
        key(PK; "Subvention No.", "Period No.") { Clustered = true; }
    }
}
