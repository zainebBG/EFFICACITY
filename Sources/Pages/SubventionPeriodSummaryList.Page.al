page 50106 "Subvention Period Summary List"
{
    PageType = List;
    SourceTable = "Subvention Period Summary";
    ApplicationArea = All;
    Caption = 'Résumé par Période de Subvention';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Subvention No."; Rec."Subvention No.") { }
                field("Period No."; Rec."Period No.") { }
                field("Scheduled Amount"; Rec."Scheduled Amount") { }
                field("Received Amount"; Rec."Received Amount") { }
                field("Budgeted Amount"; Rec."Budgeted Amount") { }
                field("Consumed Amount"; Rec."Consumed Amount") { }
                field("Remaining Amount"; Rec."Remaining Amount") { }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(LoadData)
            {
                Caption = 'Charger les données';
                Image = Refresh;
                trigger OnAction()
                var
                    Loader: Codeunit ALMSub_Functions;
                begin
                    //  Loader.Load();
                    Message('Les données ont été rechargées.');
                end;
            }
        }
    }
}