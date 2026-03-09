page 50117 "Job Analysis Monthly"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    SourceTable = "Analysis Buffer";
    SourceTableTemporary = true;
    Caption = 'Analyse des temps par Projet (Mensuel)';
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
                field("Job No."; Rec."Job No.") { ApplicationArea = All; }
                field("Job Description"; Rec."Job Description") { ApplicationArea = All; }
                field("Qty Realized"; Rec."Qty Realized")
                {
                    ApplicationArea = All;
                    trigger OnDrillDown()
                    begin
                        DrillToTSLines();
                    end;
                }
                field("Cost Realized"; Rec."Cost Realized") { ApplicationArea = All; }
                field("Qty Budget"; Rec."Qty Budget") { ApplicationArea = All; }
                field("Cost Budget"; Rec."Cost Budget") { ApplicationArea = All; Caption = 'Coût Prévu'; }
                field("Variance"; Rec."Variance") { ApplicationArea = All; Caption = 'Écart Coût'; }
                field("Allocation %"; Rec."Allocation %")
                {
                    ApplicationArea = All;
                    Caption = '% Répartition Global';
                    ToolTip = '% que représente ce projet sur le total de tous les projets du mois.';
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
        Mgt.RunAnalysis(Rec, false);
        Rec.Reset(); // IMPORTANT : Retire tous les filtres
        if Rec.FindFirst() then; // Se positionne sur la première ligne
        CurrPage.Update(false);
    end;

    local procedure DrillToTSLines()
    var
        TSLine: Record "Time Sheet Line";
        TSHeader: Record "Time Sheet Header";
        Res: Record Resource;
    begin
        // On cherche toutes les feuilles de temps qui chevauchent le mois
        TSHeader.SetFilter("Starting Date", '<=%1', Rec."Ending Date");
        TSHeader.SetFilter("Ending Date", '>=%1', Rec."Starting Date");

        if TSHeader.FindSet() then
            repeat
                // FILTRE MAD DANS LE DRILL-DOWN :
                // On vérifie que la ressource de la feuille n'est pas MAD avant de marquer les lignes
                if Res.Get(TSHeader."Resource No.") and (not Res.MAD) then begin
                    TSLine.SetRange("Time Sheet No.", TSHeader."No.");
                    TSLine.SetRange("Job No.", Rec."Job No.");
                    TSLine.SetRange(Type, TSLine.Type::Job);
                    if TSLine.FindSet() then
                        repeat
                            TSLine.Mark(true);
                        until TSLine.Next() = 0;
                end;
            until TSHeader.Next() = 0;

        TSLine.SetRange("Time Sheet No.");
        TSLine.SetRange("Job No.");
        TSLine.MarkedOnly(true);

        // Affichage dans la page standard 952
        Page.Run(Page::"Time Sheet Lines", TSLine);
    end;
}