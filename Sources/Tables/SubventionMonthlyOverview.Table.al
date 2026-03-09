table 50106 "Subvention Monthly Overview"
{
    DataClassification = ToBeClassified;
    Caption = 'Subvention Monthly Overview';

    fields
    {
        field(1; "Period"; Integer)
        {
            Caption = 'Période';
            DataClassification = CustomerContent;
        }

        field(2; "Subvention No."; Code[20])
        {
            Caption = 'Subvention ID';
            DataClassification = CustomerContent;
        }

        field(3; Year; Integer)
        {
            Caption = 'Année';
            DataClassification = CustomerContent;
        }

        field(4; Month; Integer)
        {
            Caption = 'Mois';
            DataClassification = CustomerContent;
        }

        field(5; "Month Name"; Text[20])
        {
            Caption = 'Nom du mois';
            DataClassification = CustomerContent;
        }
        field(6; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
            // CalcFormula = lookup("ALMSub_Subvention"."Amount" where("Subvention No." = field("Subvention No.")));
        }

        field(7; "Consumption Amount"; Decimal)
        {
            Caption = 'Consumption Amount';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(8; "Variance"; Decimal)
        {
            Caption = 'Écart';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(9; "Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Dimension 1';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
            DataClassification = CustomerContent;
        }
        field(10; "Total Consumption Amount"; Decimal)
        {
            Caption = 'Total Consumption Amount';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Subvention Monthly Overview"."Consumption Amount" where("Subvention No." = field("Subvention No.")));
        }
    }

    keys
    {
        key(PK; "Subvention No.", Period)
        {
            Clustered = true;
        }
    }
}
