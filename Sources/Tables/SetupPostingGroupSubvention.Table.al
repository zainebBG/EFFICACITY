table 50107 "Setup Posting Group Subvention"
{
    DataClassification = CustomerContent;
    Caption = 'Setup Posting Group Subvention';
    LookupPageID = "Setup Posting Group Subvention";

    fields
    {

        field(1; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension';
            NotBlank = true;
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                //     UpdateMapToICDimensionCode();
            end;
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Dimension Code';
            OptimizeForTextSearch = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));
            NotBlank = true;

            trigger OnValidate()
            begin
                if UpperCase("Dimension Code") = Text002 then
                    Error(Text003,
                      FieldCaption("Dimension Code"));
            end;
        }
        field(3; Name; Text[50])
        {
            Caption = 'Name';
            OptimizeForTextSearch = true;
        }
        field(4; "Posting Group"; code[20])
        {
            Caption = 'Posting Group';
            TableRelation = "G/L Account"."No.";
        }
        field(5; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(6; "Last Modified Date Time"; DateTime)
        {
            Caption = 'Last Modified Date Time';
        }
        field(7; "Global Posting Group No."; Integer)
        {
            Caption = 'Global Posting Group No.';
            Editable = true;
        }
    }

    keys
    {
        key(Key1; "Dimension Code", Code, "Posting Group")
        {
            Clustered = true;
        }
        key(Key3; Name)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Dimension Code", Code, "Posting Group")
        {
        }
    }
    trigger OnInsert()
    var
        SetupPostingGroupsubvention: Record "Setup Posting Group Subvention";
    begin
        if SetupPostingGroupsubvention.FindSet() then
            "Global Posting Group No." := SetupPostingGroupsubvention.Count() + 1
        else
            "Global Posting Group No." := 1;

    end;

    trigger OnModify()
    begin
        // if Code <> xRec.Code then
        //     "Global Posting Group No." := GetPostingGroupeNo();
    end;

    local procedure GetPostingGroupeNo(): Integer
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        case Rec."Posting Group" of
            GeneralLedgerSetup."Posting Group Subvention 1":
                exit(1);
            GeneralLedgerSetup."Posting Group Subvention 2":
                exit(2);
            GeneralLedgerSetup."Posting Group Subvention 3":
                exit(3);
            GeneralLedgerSetup."Posting Group Subvention 4":
                exit(4);
            GeneralLedgerSetup."Posting Group Subvention 5":
                exit(5);
            GeneralLedgerSetup."Posting Group Subvention 6":
                exit(6);
            GeneralLedgerSetup."Posting Group Subvention 7":
                exit(7);
            GeneralLedgerSetup."Posting Group Subvention 8":
                exit(8);
            else
                exit(0);
        end;
    end;

    var
        Text002: Label '(CONFLICT)';
        Text003: Label '%1 can not be (CONFLICT). This name is used internally by the system.';


}