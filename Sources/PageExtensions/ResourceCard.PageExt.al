pageextension 50105 "Resource Card Ext" extends "Resource Card"
{
    layout
    {
        addlast(General)
        {
            field("Resource Type"; Rec."Resource Type")
            {
                ApplicationArea = all;
                Caption = 'Resource Type';
                Visible = true;
                trigger OnValidate()
                var
                    TimeSheetHeader: Record "Time Sheet Header";
                    TimeSheetLine: Record "Time Sheet Line";
                begin
                    if Rec."Resource Type" <> xRec."Resource Type" then
                        TimeSheetHeader.SetRange("Resource No.", Rec."No.");
                    if TimeSheetHeader.FindSet() then
                        repeat
                            TimeSheetHeader.Validate("Resource Type", Rec."Resource Type");
                            TimeSheetHeader.Modify();
                        until TimeSheetHeader.Next() = 0;
                end;
            }
            field("Project Manager"; Rec."Project Manager")
            {
                ApplicationArea = all;
                Caption = 'Project Manager';
                Visible = true;

                // C'est ici que l'on gère le dynamisme
                trigger OnValidate()
                begin
                    UpdateVisibility();
                    CurrPage.Update(); // Force Business Central à redessiner la page immédiatement
                end;
            }
            field("MAD"; Rec."MAD")
            {
                ApplicationArea = all;
                Visible = true;
            }
        }
        modify("No.")
        {
            // Optionnel : on s'assure que la page se rafraîchit bien
            trigger OnAfterValidate()
            begin
                UpdateVisibility();
            end;
        }
        modify(Blocked)
        {
            trigger OnAfterValidate()
            begin
                if Rec.Blocked then
                    Rec."Use Time Sheet" := false;
            end;
        }
        addafter(General)
        {
            group("Project Management Links")
            {
                Caption = 'Team members linked to this Project Manager';
                Visible = IsVisibleTeam;
                part("Resource PM Link Subform"; "Resource PM Link Subform")
                {
                    Caption = '';
                    ApplicationArea = All;
                    SubPageLink = "PM User ID" = field("Time Sheet Owner User ID");
                }
            }
        }
    }
    actions
    {
        addlast(Navigation)
        {
            group("ActionGroupHistory")
            {
                Caption = 'Historique';
                Image = History;

                action(ViewCostHistory)
                {
                    ApplicationArea = All;
                    Caption = 'Historique des coûts';
                    ToolTip = 'Consulter l''évolution des coûts unitaires de cette ressource à travers le temps.';
                    Image = History;
                    RunObject = Page "Resource Cost History";
                    RunPageLink = "Resource No." = field("No.");
                    Promoted = true;
                    PromotedCategory = Category7; // Category "Related"
                }
            }

        }
    }


    var
        IsVisibleTeam: Boolean;
        UserHasSecurityAccess: Boolean;

    trigger OnOpenPage()
    begin
        // 1. On vérifie d'abord si l'utilisateur CONNECTÉ a le droit de voir ce genre d'infos (Sécurité)
        UserHasSecurityAccess := CheckUserSecurity();
    end;

    trigger OnAfterGetRecord()
    begin
        // 2. À chaque fois qu'on change de fiche, on recalcule la visibilité
        UpdateVisibility();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // 3. Pour une nouvelle ressource, on réinitialise
        UpdateVisibility();
    end;

    local procedure UpdateVisibility()
    begin
        // La section n'est visible QUE SI :
        // L'utilisateur a les droits ET la case "Chef de Projet" est cochée sur la fiche actuelle
        IsVisibleTeam := UserHasSecurityAccess and Rec."Project Manager";
    end;

    local procedure CheckUserSecurity(): Boolean
    var
        UserSetup: Record "User Setup";
        ResourcePM: Record Resource;
    begin
        // Admin Feuilles de temps ?
        if UserSetup.Get(UserId()) then
            if UserSetup."Time Sheet Admin." then
                exit(true);

        // Chef de Projet lui-même ?
        ResourcePM.SetRange("Time Sheet Owner User ID", UserId());
        if ResourcePM.FindFirst() then
            if ResourcePM."Project Manager" then
                exit(true);

        exit(false);
    end;
}