page 50115 "Resource Cost History"
{
    PageType = List;
    SourceTable = "Resource Cost History";
    Caption = 'Resource Cost History';
    SourceTableView = sorting("Resource No.", "Line No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = all;
                    Caption = 'Line No.';
                    Visible = false; // On masque ce champ car il est principalement utilisé pour le tri et la gestion des versions
                }
                field("Resource No."; Rec."Resource No.")
                {

                    ApplicationArea = all;
                    Caption = 'Resource No.';
                    Visible = false; // On masque ce champ car il est déjà présent dans le lien de la page
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = all;
                    Caption = 'Starting Date';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = all;
                    Caption = 'Ending Date';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = all;
                    Caption = 'Unit Cost';
                    DecimalPlaces = 2 : 5;
                }
            }
        }
    }
}