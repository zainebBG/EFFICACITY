table 50105 "Subvention Job Summary"
{
    DataClassification = ToBeClassified;
    Caption = 'Subvention Job Ledger Summary';

    fields
    {
        field(1; "Subvention No."; Code[20])
        {
            Caption = 'Subvention No.';
            TableRelation = ALMSub_Subvention."Subvention No.";
            DataClassification = CustomerContent;
        }
        field(2; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
        }
        field(3; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(4; "Invoiced Amount"; Decimal)
        {
            Caption = 'Invoiced Amount';
            DecimalPlaces = 2;
            DataClassification = CustomerContent;
        }
        field(5; "Billable Amount"; Decimal)
        {
            Caption = 'Billable Amount';
            DecimalPlaces = 2;
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Job No." = field("Job No."),
                                                                            "Line Type" = filter(Billable)));
        }
        field(6; "Budget Amount"; Decimal)
        {
            Caption = 'Budget Amount';
            DecimalPlaces = 2;
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Job No." = field("Job No."),
                                                                            "Line Type" = filter(Budget)));
        }
        field(7; "Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Dimension 1';
            // FieldClass = FlowField;
            // CalcFormula = lookup("Job Ledger Entry"."Global Dimension 1 Code" where("Job No." = field("Job No.")));
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
            DataClassification = CustomerContent;
        }
        field(8; "Global Dimension 2 Code"; Code[20])
        {
            Caption = 'Dimension 2';
            // FieldClass = FlowField;
            // CalcFormula = lookup("Job Ledger Entry"."Global Dimension 1 Code" where("Job No." = field("Job No.")));
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
            DataClassification = CustomerContent;
        }
        field(9; "Global Dimension 3 Code"; Code[20])
        {
            Caption = 'Dimension 2';
            // FieldClass = FlowField;
            // CalcFormula = lookup("Job Ledger Entry"."Global Dimension 1 Code" where("Job No." = field("Job No.")));
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
            DataClassification = CustomerContent;
        }
        field(10; "Shortcut Dimension 5 Code"; Code[20])
        {
            AccessByPermission = TableData "Dimension Combination" = R;
            Caption = 'Shortcut Dimension 5 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 5 Code", "Shortcut Dimension 5 Code", 5);
            end;
        }
        field(11; "Job Planning Line No."; Integer)
        {
            Caption = 'Job Planning Line No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Job No.", "Subvention No.") { Clustered = true; }
    }
    procedure UpdateDimValueGlobalDimNo(xDimCode: Code[20]; DimCode: Code[20]; ShortcutDimNo: Integer)
    var
        DimensionValue: Record "Dimension Value";
        DimensionSetEntry: Record "Dimension Set Entry";
        DimMgt: Codeunit DimensionManagement;
        Text023: Label '%1\You cannot use the same dimension twice in the same setup.';
        Dim: Record Dimension;
    begin
        if Dim.CheckIfDimUsed(DimCode, ShortcutDimNo, '', '', 0) then
            Error(Text023, Dim.GetCheckDimErr());
        if xDimCode <> '' then begin
            DimensionValue.SetRange("Dimension Code", xDimCode);
            DimensionValue.ModifyAll("Global Dimension No.", 0);

            DimensionSetEntry.UpdateGlobalDimensionNo(xDimCode, 0);
        end;
        if DimCode <> '' then begin
            DimensionValue.SetRange("Dimension Code", DimCode);
            DimensionValue.ModifyAll("Global Dimension No.", ShortcutDimNo);

            DimensionSetEntry.UpdateGlobalDimensionNo(DimCode, ShortcutDimNo);
        end;
        Modify();
    end;
}