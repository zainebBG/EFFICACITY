Table 50109 "Invoicing Monthes"
{
    // SP21

    Caption = 'Invoicing Monthes';
    DrillDownPageId = "Invoicing Monthes List";
    LookupPageId = "Invoicing Monthes List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            Description = 'SP21';
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
            Description = 'SP21';
        }
        field(3; "January"; Boolean)
        {
            Caption = 'January';
            Description = 'SP21';
        }
        field(4; "February"; Boolean)
        {
            Caption = 'February';
            Description = 'SP21';
        }
        field(5; "March"; Boolean)
        {
            Caption = 'March';
            Description = 'SP21';
        }
        field(6; "April"; Boolean)
        {
            Caption = 'April';
            Description = 'SP21';
        }
        field(7; "May"; Boolean)
        {
            Caption = 'May';
            Description = 'SP21';
        }
        field(8; "June"; Boolean)
        {
            Caption = 'June';
            Description = 'SP21';
        }
        field(9; "July"; Boolean)
        {
            Caption = 'July';
            Description = 'SP21';
        }
        field(10; "August"; Boolean)
        {
            Caption = 'August';
            Description = 'SP21';
        }
        field(11; "September"; Boolean)
        {
            Caption = 'September';
            Description = 'SP21';
        }
        field(12; "October"; Boolean)
        {
            Caption = 'October';
            Description = 'SP21';
        }
        field(13; "November"; Boolean)
        {
            Caption = 'November';
            Description = 'SP21';
        }
        field(14; "December"; Boolean)
        {
            Caption = 'December';
            Description = 'SP21';
        }
    }
    keys
    {
        key(key1; "Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Description")
        {
        }
    }
}