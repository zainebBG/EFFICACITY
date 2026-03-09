table 50104 "Subvention Line"
{
    DataClassification = CustomerContent;
    Caption = 'Subvention Line';

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = SystemMetadata;
            Caption = 'Line No.';
        }

        field(2; "Subvention No."; Code[20])
        {
            TableRelation = ALMSub_Subvention."Subvention No.";
            DataClassification = CustomerContent;
            Caption = 'Subvention No.';
        }

        field(3; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                DefDim: Record "Default Dimension";
            begin
                DefDim.SetRange("Table ID", DATABASE::Job);
                DefDim.SetRange("No.", "Job No.");
                if DefDim.FindSet() then
                    repeat
                        if DefDim."Dimension Code" = GetShortcutDim1Code() then
                            "Job Shortcut Dimension 1 Code" := DefDim."Dimension Value Code";
                        if DefDim."Dimension Code" = GetShortcutDim2Code() then
                            "Job Shortcut Dimension 2 Code" := DefDim."Dimension Value Code";
                        if DefDim."Dimension Code" = GetShortcutDim3Code() then
                            "Job Shortcut Dimension 3 Code" := DefDim."Dimension Value Code";
                    until DefDim.Next() = 0;

            end;
        }
        field(4; "Expected Settlement Date"; Date)
        {
            Caption = 'Expected Settlement Date';
            DataClassification = CustomerContent;
        }
        field(5; "Actual Settlement Date"; Date)
        {
            Caption = 'Actual Settlement Date';
            DataClassification = CustomerContent;
        }
        field(6; "Job Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Job Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));
        }
        field(7; "Job Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Job Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));
        }
        field(8; "Job Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Job Shortcut Dimension 3 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));
        }
        field(9; "Job Description"; Text[200])
        {
            Caption = 'Job Description';
            DataClassification = CustomerContent;
        }

        field(10; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
    }

    keys
    {
        key(PK; "Line No.", "Subvention No.")
        {
            Clustered = true;
        }
    }

    local procedure GetShortcutDim1Code(): Code[20]
    var
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.GET();
        EXIT(GLSetup."Shortcut Dimension 1 Code");
    end;

    local procedure GetShortcutDim2Code(): Code[20]
    var
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.GET();
        EXIT(GLSetup."Shortcut Dimension 2 Code");
    end;

    local procedure GetShortcutDim3Code(): Code[20]
    var
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.GET();
        EXIT(GLSetup."Shortcut Dimension 3 Code");
    end;

    var
        Functions: Codeunit "ALMSub_Functions";
}
