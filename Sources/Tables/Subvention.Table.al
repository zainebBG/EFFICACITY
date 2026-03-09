table 50102 "ALMSub_Subvention"
{
    DataClassification = CustomerContent;
    DrillDownPageId = "ALMSub_Subvention Card";
    LookupPageId = "ALMSub_Subvention Card";
    Caption = 'Subvention';

    fields
    {
        field(1; "Subvention No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Subvention No.';
            trigger OnValidate()
            begin
                if "Subvention No." <> xRec."Subvention No." then begin
                    Cdu_NoSeries.TestManual(ALMSub_Functions.GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Subvention Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Subvention Name';
        }
        field(3; "Funding Organization"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Funding Organization';
            //  TableRelation = "Funding Organization";

            trigger OnValidate()
            var
                FundingOrganization: Record "Funding Organization";
                GetText021: Label 'The %1 does not exist in your bank list.', comment = '%1=Funding Organization';
            begin
                // if not FundingOrganization.Get("Funding Organization") then
                //     Error(GetText021, "Funding Organization")
                // else begin
                //     Description := FundingOrganization."Funding Organization Desc";
                //     "Subvention Type" := FundingOrganization."Subvention Type";
                //     Rec.validate("Subvention Duration (Years)", FundingOrganization."Duration (Years)");
                //     Rec.validate("Shortcut Dimension 5 Code", FundingOrganization."Shortcut Dimension 5 Code");
                //     Rec."End Date" := CalcDate('<-1M>', Rec."Receipt Date") + (FundingOrganization."Duration (Years)" * 365);
                // end;
                // if ("Funding Organization" <> xRec."Funding Organization") and ("Funding Organization" = '') then begin
                //     Description := '';
                //     Rec.validate("Subvention Duration (Years)", 0);
                //     exit;
                // end;
            end;
        }
        field(4; "Total Budget"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Budget';
            DecimalPlaces = 2;
        }
        field(6; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
            trigger OnValidate()
            begin
                if "End Date" < "Receipt Date" then
                    Error('The end date must be greater than the start date.');
            end;
        }
        field(8; Status; Enum "ALMSub_Subvention Status")
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
        }
        field(10; "Project No."; Code[20])
        {
            TableRelation = job."No.";
            DataClassification = CustomerContent;
            Caption = 'Project No.';
        }
        field(11; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(12; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(13; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(20; "Shortcut Dimension 3 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,3';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 3 Code", "Shortcut Dimension 3 Code", 3);
            end;
        }
        field(22; "Shortcut Dimension 4 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,4';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 4 Code", "Shortcut Dimension 4 Code", 4);
            end;
        }
        field(24; "Shortcut Dimension 5 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,5';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));
            trigger OnValidate()
            var
                SetupPostingGroupsubvention: Record "Setup Posting Group Subvention";
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 5 Code", "Shortcut Dimension 5 Code", 5);

            end;
        }
        field(28; "Shortcut Dimension 6 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,6';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 6 Code", "Shortcut Dimension 6 Code", 6);
            end;
        }
        field(29; "Shortcut Dimension 7 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,7';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));
            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 7 Code", "Shortcut Dimension 7 Code", 7);
            end;
        }
        field(30; "Shortcut Dimension 8 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,8';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));

            trigger OnValidate()
            begin
                UpdateDimValueGlobalDimNo(xRec."Shortcut Dimension 8 Code", "Shortcut Dimension 8 Code", 8);
            end;
        }
        field(14; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            TableRelation = "Dimension Set Entry"."Dimension Set ID";
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(16; "Subvention Type"; Enum "ALMSub_Subvention Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Subvention Type';
        }
        field(18; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(7; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }
        field(9; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            DataClassification = CustomerContent;
        }
        field(15; "Requested Amount"; Decimal)
        {
            Caption = 'Requested Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }

        field(17; "Accepted Percentage"; Decimal)
        {
            Caption = 'Accepted Percentage %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(19; "Disbursed Amount"; Decimal)
        {
            Caption = 'Disbursed Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 2;
        }
        field(21; "Subvention Duration (Years)"; Integer)
        {
            Caption = 'Subvention Duration (Years)';
            DataClassification = CustomerContent;

        }
        field(25; "No. of Projects"; Integer)
        {
            Caption = 'Projects';
            // CalcFormula = count(Job where("Subvention No." = field("Subvention No.")));
            // Editable = false;
            // FieldClass = FlowField;
        }
        field(26; "No. of Invoices"; Integer)
        {
            Caption = 'Invoices';
            FieldClass = FlowField;
            CalcFormula = count("Sales Line" where("Shortcut Dimension 1 Code" = field("Shortcut Dimension 1 Code")));
            Editable = false;
        }
        field(27; "No. of Posted Invoices"; Integer)
        {
            Caption = 'Posted Invoices';
            CalcFormula = count("Sales Invoice Line" where("Shortcut Dimension 1 Code" = field("Shortcut Dimension 1 Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(56; "Global Dimension 1 Filter"; Code[20])
        {
            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(57; "Global Dimension 2 Filter"; Code[20])
        {
            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(58; "Posting Group Subvention"; Code[20])
        {
            Caption = 'Posting Group Subvention';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where(code = field("Shortcut Dimension 5 Code"));
        }

    }

    keys
    {
        key(PK; "Subvention No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        InitInsert();
        ALMSub_SubventionDimHandler.GenerateDimSetFromShortcuts(Rec);
    end;

    procedure InitInsert()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        SubventionDimHandler: Codeunit ALMSub_SubventionDimHandler;
    begin
        if "Subvention No." = '' then begin
            GeneralLedgerSetup.Get();
            GeneralLedgerSetup.TestField("Subventions No. Series");
            Cdu_NoSeries.AreRelated(ALMSub_Functions.GetNoSeriesCode(), "No. Series");
            "Subvention No." := Cdu_NoSeries.GetNextNo(GeneralLedgerSetup."Subventions No. Series", Today, true);

        end;
    end;

    procedure AssistEdit(OldOperationFlowHeader: Record ALMSub_Subvention): Boolean
    var
        ALMSub_SubventionRec: Record ALMSub_Subvention;
        ALMSub_Functins: Codeunit "ALMSub_Functions";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        ALMSub_SubventionRec.Copy(Rec);
        GeneralLedgerSetup.Get();
        GeneralLedgerSetup.TestField("Subventions No. Series");
        if Cdu_NoSeries.LookupRelatedNoSeries(ALMSub_Functins.GetNoSeriesCode(), OldOperationFlowHeader."No. Series", ALMSub_SubventionRec."No. Series") then begin
            Cdu_NoSeries.GetNextNo(ALMSub_SubventionRec."Subvention No.");
            if ALMSub_SubventionRec.Get(ALMSub_SubventionRec."Subvention No.") then
                Error(Text051Lbl, LowerCase(ALMSub_SubventionRec."Subvention No."));
            Rec := ALMSub_SubventionRec;
            exit(true);
        end;
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;
        DimMgt.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");

    end;

    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    begin
        DimMgt.GetShortcutDimensions(Rec."Dimension Set ID", ShortcutDimCode);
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

    procedure ShowDimensions() IsChanged: Boolean
    var
        OldDimSetID: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        OldDimSetID := "Dimension Set ID";
        // "Dimension Set ID" :=
        //   DimMgt.EditDimensionSet(
        //     Rec, "Dimension Set ID", StrSubstNo('%1 %2 %3', "Subvention No.","Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");


        // IsChanged := OldDimSetID <> "Dimension Set ID";
    end;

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
        DimMgt: Codeunit DimensionManagement;
        Text023: Label '%1\You cannot use the same dimension twice in the same setup.';
        Dim: Record Dimension;
        ALMSub_SubventionDimHandler: Codeunit "ALMSub_SubventionDimHandler";
        Cdu_NoSeries: Codeunit "No. Series";
        ALMSub_Functions: Codeunit "ALMSub_Functions";
        Text051Lbl: Label 'The Subvention No. %1 already exists.', comment = '%1=Subvention No.';
}
