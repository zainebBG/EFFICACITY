page 50103 "ALMSub_Subvention Card"
{
    PageType = Card;
    SourceTable = "ALMSub_Subvention";
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Subvention';
    Editable = true;


    layout
    {
        area(content)
        {

            group(General)
            {
                field("Subvention No."; Rec."Subvention No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Subvention No. field.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;

                    trigger OnValidate()
                    begin
                        if Rec."Subvention No." = '' then
                            ViewsListPart := false
                        else
                            ViewsListPart := true;
                    end;
                }
                field("Subvention Name"; Rec."Subvention Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Subvention Name field.';

                }
                field("Funding Organization"; Rec."Funding Organization")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Funding Organization field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Subvention Type"; Rec."Subvention Type")
                {
                    ToolTip = 'Specifies the value of the Subvention Type field.', Comment = '%';
                }
                field(Status; Rec."Status")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Approval Date field.', Comment = '%';
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = all;
                    Caption = 'Receipt Date';
                    trigger OnValidate()
                    var
                        Updater: Codeunit ALMSub_Functions;
                        SubMonthlyOverview: Page "Subvention Monthly Overview";
                        SubMonth: Record "Subvention Monthly Overview";
                        EndDate: Date;
                    begin
                        if (Rec."Subvention Duration (Years)" <> 0) and (Rec."Receipt Date" <> 0D) then
                            Rec."End Date" := CalcDate('<-1M>', Rec."Receipt Date") + (Rec."Subvention Duration (Years)" * 365);

                        // If (Rec."Subvention Duration (Years)" > 0) and (Rec."Receipt Date" <> 0D) then begin
                        //     Updater.FillOverviewFromSubvention(Rec."Subvention No.", Rec."Receipt Date", Rec."Subvention Duration (Years)", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
                        //     CurrPage."Subvention Monthly Overview".Page.Update(true);
                        // end;
                    end;
                }
                field("Subvention Duration (Years)"; Rec."Subvention Duration (Years)")
                {
                    ToolTip = 'Specifies the value of the Subvention Duration (Years) field.', Comment = '%';

                    trigger OnValidate()
                    var
                        Updater: Codeunit ALMSub_Functions;
                        SubMonthlyOverview: Page "Subvention Monthly Overview";
                        SubMonth: Record "Subvention Monthly Overview";
                    begin
                        if (Rec."Subvention Duration (Years)" <> 0) and (Rec."Receipt Date" <> 0D) then
                            Rec."End Date" := CalcDate('<-1M>', Rec."Receipt Date") + (Rec."Subvention Duration (Years)" * 365);
                        // If (Rec."Subvention Duration (Years)" > 0) and (Rec."Receipt Date" <> 0D) then begin
                        //     Updater.FillOverviewFromSubvention(Rec."Subvention No.", Rec."Receipt Date", Rec."Subvention Duration (Years)", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
                        //   //  CurrPage."Subvention Monthly Overview".Page.Update(true);
                        // end;
                    end;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the End Date field.';
                }
                field("Shortcut Dimension 5 Code"; Rec."Shortcut Dimension 5 Code")
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        SetupPostingGroupsubvention: Record "Setup Posting Group Subvention";
                    begin
                        if Rec."Shortcut Dimension 5 Code" = '' then
                            ViewsListPartDim := false
                        else
                            ViewsListPartDim := true;
                        SetupPostingGroupsubvention.SetRange(Code, Rec."Shortcut Dimension 5 Code");
                        if SetupPostingGroupsubvention.FindFirst() then
                            Rec."Posting Group Subvention" := SetupPostingGroupsubvention."Posting Group";
                    end;
                }
                field("Posting Group Subvention"; Rec."Posting Group Subvention")
                {
                    ApplicationArea = all;
                }
            }

            part(SubventionGLEntryListPart; "Subvention G/L Entry ListPart")
            {
                Caption = 'Subvention Constaté';
                ApplicationArea = Basic, Suite;
                SubPageLink = "Document Type" = filter(' ' | Invoice | 'Credit Memo' | 'Finance Charge Memo' | Reminder),
                "Shortcut Dimension 5 Code" = field("Shortcut Dimension 5 Code"),
                "G/L Account No." = field("Posting Group Subvention");
                Visible = ViewsListPartDim;

            }
            part(SubventionGLEntryListPart1; "Subvention G/L Entry ListPart")
            {
                Caption = 'Paiement subvention';
                ApplicationArea = Basic, Suite;
                SubPageLink = "Document Type" = filter(Payment | Refund),
                "Shortcut Dimension 5 Code" = field("Shortcut Dimension 5 Code"),
                "Bal. Account No." = field("Posting Group Subvention");
                Visible = ViewsListPartDim;

            }
            part("Subvention Job Lines Sub"; "Subvention Job Lines Sub")
            {
                ApplicationArea = All;
                SubPageLink = "Subvention No." = field("Subvention No.");
                Visible = ViewsListPart;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        xRec.Init();
        if Rec."Subvention No." = '' then
            ViewsListPart := false
        else
            ViewsListPart := true;
        if Rec."Shortcut Dimension 5 Code" = '' then
            ViewsListPartDim := false
        else
            ViewsListPartDim := true;
    end;

    trigger OnOpenPage()
    var
        PowerBIServiceMgt: Codeunit "Power BI Service Mgt.";
    begin
        PowerBIServiceMgt.AddReportVisualForContext('a62bd5e9-e474-4e3b-9a0b-ec9bd17618d4', 'reports', '3d53b24d108ece9d3582', 'SandBox');

        SetDimensionVisibility();
        if Rec."Subvention No." = '' then
            ViewsListPart := false
        else
            ViewsListPart := true;
        if Rec."Shortcut Dimension 5 Code" = '' then
            ViewsListPartDim := false
        else
            ViewsListPartDim := true;
    END;

    local procedure SetDimensionVisibility()
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        DimVisible1 := false;
        DimVisible2 := false;
        DimVisible3 := false;
        DimVisible4 := false;
        DimVisible5 := false;
        DimVisible6 := false;
        DimVisible7 := false;
        DimVisible8 := false;
        DimMgt.UseShortcutDims(
          DimVisible1, DimVisible2, DimVisible3, DimVisible4, DimVisible5, DimVisible6, DimVisible7, DimVisible8);

        Clear(DimMgt);
    end;

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        IsHandled: Boolean;
    begin

        DimMgt.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, Rec."Dimension Set ID");
    end;

    var
        DimMgt: Codeunit DimensionManagement;
        PlanningLine: Record "Job Planning Line";
        Functions: Codeunit ALMSub_Functions;
        ShortcutDimCode: array[8] of Code[20];
        ViewsListPart: Boolean;
        ViewsListPartDim: Boolean;
        DimVisible1: Boolean;
        DimVisible2: Boolean;
        DimVisible3: Boolean;
        DimVisible4: Boolean;
        DimVisible5: Boolean;
        DimVisible6: Boolean;
        DimVisible7: Boolean;
        DimVisible8: Boolean;
        UserDidNotAcceptPowerBITermsErr: Label 'We cannot perform this action, because you havent''t set up the Power BI integration.';
}