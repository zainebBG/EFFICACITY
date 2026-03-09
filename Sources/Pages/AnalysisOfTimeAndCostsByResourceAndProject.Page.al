page 50116 "Resource Project Analysis"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    SourceTable = "Analysis Buffer";
    SourceTableTemporary = true;
    Caption = 'Analyse Temps & Coûts par Ressource/Projet';
    InsertAllowed = false;
    ModifyAllowed = false;
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Starting Date"; Rec."Starting Date") { ApplicationArea = All; }
                field("Ending Date"; Rec."Ending Date") { ApplicationArea = All; }
                field("Resource No."; Rec."Resource No.") { ApplicationArea = All; }
                field("Resource Name"; Rec."Resource Name") { ApplicationArea = All; }
                field("Job No."; Rec."Job No.") { ApplicationArea = All; }
                field("Qty Realized"; Rec."Qty Realized")
                {
                    ApplicationArea = All;
                    trigger OnDrillDown()
                    begin
                        DrillToTSLines();
                    end;
                }
                field("Cost Realized"; Rec."Cost Realized") { ApplicationArea = All; }
                field("Qty Budget"; Rec."Qty Budget") { ApplicationArea = All; Caption = 'Qté Prévue'; }
                field("Cost Budget"; Rec."Cost Budget") { ApplicationArea = All; Caption = 'Coût Prévu'; }
                field("Variance"; Rec."Variance")
                {
                    ApplicationArea = All;
                    Caption = 'Écart Coût';
                    Style = Attention;
                    StyleExpr = Rec.Variance < 0;
                }
                field("Allocation %"; Rec."Allocation %")
                {
                    ApplicationArea = All;
                    Caption = '% Répartition';
                    ToolTip = '% de temps de la ressource sur ce projet par rapport à son total mensuel.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        RefreshData();
    end;

    local procedure RefreshData()
    var
        Mgt: Codeunit "Project Analysis Management";
    begin
        Mgt.RunAnalysis(Rec, true);
        if Rec.FindFirst() then;
        CurrPage.Update(false);
    end;

    local procedure DrillToTSLines()
    var
        TSLine: Record "Time Sheet Line";
        TSHeader: Record "Time Sheet Header";
    begin
        TSHeader.SetRange("Resource No.", Rec."Resource No.");
        TSHeader.SetFilter("Starting Date", '<=%1', Rec."Ending Date");
        TSHeader.SetFilter("Ending Date", '>=%1', Rec."Starting Date");
        if TSHeader.FindSet() then
            repeat
                TSLine.SetRange("Time Sheet No.", TSHeader."No.");
                TSLine.SetRange("Job No.", Rec."Job No.");
                TSLine.SetRange(Type, TSLine.Type::Job);
                if TSLine.FindSet() then
                    repeat
                        TSLine.Mark(true);
                    until TSLine.Next() = 0;
            until TSHeader.Next() = 0;
        TSLine.SetRange("Time Sheet No.");
        TSLine.SetRange("Job No.");
        TSLine.MarkedOnly(true);
        Page.Run(Page::"Time Sheet Lines", TSLine); // Page 952
    end;
}