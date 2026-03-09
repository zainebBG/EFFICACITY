table 50100 "ALMSub_Subvention Budget Line"
{
    DataClassification = CustomerContent;
    Caption = 'Subvention Budget Line';

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(2; "Subvention No."; Code[20])
        {
            TableRelation = ALMSub_Subvention."Subvention No.";
            Caption = 'Subvention No.';
        }
        field(3; "Job No."; Code[20])
        {
            TableRelation = Job."No.";
            FieldClass = FlowField;
            CalcFormula = lookup(Job."No." where("Global Dimension 1 Code" = field("Global Dimension 1 Code"),
                                                "Global Dimension 2 Code" = field("Global Dimension 2 Code")));
            Caption = 'Job No.';
        }
        field(4; "Job Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." WHERE("Job No." = FIELD("Job No."));
            FieldClass = FlowField;
            CalcFormula = lookup("Job Task"."Job Task No." where("Job No." = field("Job No."),
                                                "Global Dimension 1 Code" = field("Global Dimension 1 Code"),
                                                "Global Dimension 2 Code" = field("Global Dimension 2 Code")));
            Caption = 'Job Task No.';
        }
        field(5; "Job Task Type"; Enum "Job Task Type")
        {
            Caption = 'Project Task Type';

            TableRelation = "Job Task"."Job Task Type" WHERE("Job No." = field("Job No."),
                                                             "Job Task No." = field("Job Task No."),
                                                             "Job Task Type" = filter("Job Task Type"::Total | "Job Task Type"::"End-Total"));
        }
        field(6; "Expense Type"; Option)
        {
            OptionMembers = Salary,Material,Service,Other;
            DataClassification = CustomerContent;
            Caption = 'Expense Type';
        }
        field(7; "Consumed Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Consumed Amount';
            DecimalPlaces = 2;
        }
        field(8; "Consumption Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Consumption Date';
            trigger OnValidate()
            begin
                CalculatePeriodNo();
            end;
        }
        field(9; "Period No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Period No.';
        }
        field(10; "Schedule (Total Cost)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Job No." = field("Job No."),
                                                                            "Job Task No." = field("Job Task No."),
                                                                            "Job Task No." = field(filter(Totaling)),
                                                                            "Schedule Line" = const(true)));
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Schedule (Total Cost)';
        }
        field(11; "Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Dimension 1';
            TableRelation = ALMSub_Subvention."Shortcut Dimension 1 Code" WHERE("Subvention No." = field("Subvention No."));
            DataClassification = CustomerContent;
        }
        field(12; "Schedule (Total Price)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Job Planning Line"."Line Amount (LCY)" where("Job No." = field("Job No."),
                                                                             "Job Task No." = field("Job Task No."),
                                                                             "Job Task No." = field(filter(Totaling)),
                                                                             "Schedule Line" = const(true)));
            Caption = 'Budget (Total Price)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Global Dimension 2 Code"; Code[20])
        {
            Caption = 'Dimension 2';
            TableRelation = ALMSub_Subvention."Shortcut Dimension 2 Code" WHERE("Subvention No." = field("Subvention No."));
            DataClassification = CustomerContent;
        }
        field(14; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            TableRelation = "Dimension Set Entry"."Dimension Set ID";
            DataClassification = CustomerContent;
        }
        field(15; "Contract (Total Price)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Line Amount (LCY)" where("Job No." = field("Job No."),
                                                                             "Job Task No." = field("Job Task No."),
                                                                             "Job Task No." = field(filter(Totaling)),
                                                                             "Contract Line" = const(true)));
            Caption = 'Billable (Total Price)';
            Editable = false;
        }
        field(16; "Contract (Invoiced Price)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = - sum("Job Ledger Entry"."Line Amount (LCY)" where("Job No." = field("Job No."),
                                                                             "Job Task No." = field("Job Task No."),
                                                                             "Job Task No." = field(filter(Totaling)),
                                                                             "Entry Type" = const(Sale)));
            Caption = 'Invoiced (Total Price)';
            Editable = false;
            FieldClass = FlowField;
        }
        // field(17; "Shortcut Dimension 3 Code"; Code[20])
        // {
        //     AccessByPermission = TableData "Dimension Combination" = R;
        //     Caption = 'Shortcut Dimension 3 Code';
        //     // TableRelation = Dimension;
        //     TableRelation = ALMSub_Subvention."Shortcut Dimension 3 Code" WHERE("Subvention No." = field("Subvention No."));

        //     trigger OnValidate()
        //     begin
        //         UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 3 Code", "Shortcut Dimension 3 Code", 3);
        //     end;
        // }
        field(18; Totaling; Text[250])
        {
            Caption = 'Totaling';
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if Totaling <> '' then
                    if not ("Job Task Type" in ["Job Task Type"::Total, "Job Task Type"::"End-Total"]) then
                        FieldError("Job Task Type");
                CalcFields(
                  "Schedule (Total Cost)",
                  "Contract (Total Price)",
                  "Contract (Invoiced Price)");
            end;
        }
        field(19; "Shortcut Dimension 4 Code"; Code[20])
        {
            AccessByPermission = TableData "Dimension Combination" = R;
            Caption = 'Shortcut Dimension 4 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 4 Code", "Shortcut Dimension 4 Code", 4);
            end;
        }
        field(20; "Shortcut Dimension 5 Code"; Code[20])
        {
            AccessByPermission = TableData "Dimension Combination" = R;
            Caption = 'Shortcut Dimension 5 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 5 Code", "Shortcut Dimension 5 Code", 5);
            end;
        }
        field(21; "Shortcut Dimension 6 Code"; Code[20])
        {
            AccessByPermission = TableData "Dimension Combination" = R;
            Caption = 'Shortcut Dimension 6 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 6 Code", "Shortcut Dimension 6 Code", 6);
            end;
        }
        field(22; "Shortcut Dimension 7 Code"; Code[20])
        {
            AccessByPermission = TableData "Dimension Combination" = R;
            Caption = 'Shortcut Dimension 7 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 7 Code", "Shortcut Dimension 7 Code", 7);
            end;
        }
        field(23; "Shortcut Dimension 8 Code"; Code[20])
        {
            AccessByPermission = TableData "Dimension Combination" = R;
            Caption = 'Shortcut Dimension 8 Code';
            TableRelation = Dimension;

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 8 Code", "Shortcut Dimension 8 Code", 8);
            end;
        }

        field(24; "Start Date"; Date)
        {
            CalcFormula = min("Job Planning Line"."Planning Date" where("Job No." = field("Job No."),
                                                                         "Job Task No." = field("Job Task No.")));
            Caption = 'Start Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "End Date"; Date)
        {
            CalcFormula = max("Job Planning Line"."Planning Date" where("Job No." = field("Job No."),
                                                                         "Job Task No." = field("Job Task No.")));
            Caption = 'End Date';
            Editable = false;
            FieldClass = FlowField;
        }

    }

    keys
    {
        key(PK; "Line No.", "Subvention No.", "Global Dimension 1 Code", "Global Dimension 2 Code")
        {
            Clustered = true;
        }
    }

    procedure CalculatePeriodNo()
    var
        Subvention: Record ALMSub_Subvention;
        DiffMonths: Integer;
    begin
        if "Subvention No." = '' then
            exit;

        if not Subvention.Get("Subvention No.") then
            exit;

        if "Consumption Date" = 0D then
            exit;

        DiffMonths := (Date2DMY("Consumption Date", 3) - Date2DMY(Subvention."Receipt Date", 3)) * 12 +
                      (Date2DMY("Consumption Date", 2) - Date2DMY(Subvention."Receipt Date", 2));

        "Period No." := DiffMonths + 1;
    end;

    procedure UpdateDimValueGlobalDimNo(xDimCode: Code[20]; DimCode: Code[20]; ShortcutDimNo: Integer)
    var
        DimensionValue: Record "Dimension Value";
        DimensionSetEntry: Record "Dimension Set Entry";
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

    var
        Text023: Label '%1\You cannot use the same dimension twice in the same setup.';
        Dim: Record Dimension;
}