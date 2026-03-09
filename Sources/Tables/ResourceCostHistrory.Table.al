table 50111 "Resource Cost History"
{
    DataClassification = ToBeClassified;
    Caption = 'Resource Cost History';
    LookupPageId = "Resource Cost History";
    DrillDownPageId = "Resource Cost History";

    // This table is used to keep track of the history of changes for resources, such as changes in project manager or resource type.

    fields
    {
        field(1; "Resource No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Resource;
            Caption = 'Resource No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Line No.';
        }
        field(3; "Starting Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Starting Date';
        }
        field(4; "Ending Date"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Ending Date';
        }
        field(5; "Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Unit Cost';
            DecimalPlaces = 2 : 5;
        }
    }

    keys
    {
        // Clé primaire standard pour les sous-tables
        key(PK; "Resource No.", "Line No.") { Clustered = true; }
        // Clé pour la recherche par date (utilisée dans les calculs)
        key(DateSearch; "Resource No.", "Starting Date", "Ending Date") { }
    }
}