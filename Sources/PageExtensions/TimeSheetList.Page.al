pageextension 50119 "TimeSheet List Ext" extends "Time Sheet List"
{
    layout
    {
        addafter("Resource No.")
        {
            field("Resource Name1"; Rec."Resource Name")
            {
                ApplicationArea = all;
                Visible = true;
            }
        }
    }

    actions
    {
        addlast(Navigation)
        {
            action(ViewTeamLines)
            {
                Caption = 'Consulter les lignes de l''équipe';
                ToolTip = 'Open the overall view of the times entered by your team members.';
                Image = TeamSales; // Icône représentant une équipe
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //Enabled = EnableTeamView;
                // Cette action ouvre la page que nous avons créée
                RunObject = Page "Team Time Sheet Lines";
            }
        }
    }
    trigger OnOpenPage()
    begin
        // if Resource.Get(Rec."Resource No.") then
        //     if (Resource."Project Manager") and (UserSecurityId() = Resource."Time Sheet Owner User ID") then
        //         EnableTeamView := true
        //     else
        //         EnableTeamView := false;

    end;

    var
        Resource: Record Resource;
        EnableTeamView: Boolean;
}
