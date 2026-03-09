
page 50105 "Subvention Monthly Overview"
{
    PageType = ListPart;
    SourceTable = "Subvention Monthly Overview";
    ApplicationArea = All;
    Caption = 'Consommation mensuelle';

    layout
    {

        area(content)
        {
            field("Subvention No."; Rec."Subvention No.")
            {
                ApplicationArea = all;
            }
            field("Total Amount"; Rec."Total Amount")
            {
                ApplicationArea = all;
            }
            field("Total Consumption Amount"; Rec."Total Consumption Amount")
            {
                ApplicationArea = all;
            }
            repeater(Period1)
            {
                field(Period; Rec.Period)
                {
                    // ToolTip = 'Specifies the value of the Période field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Year"; Rec."Year")
                {
                    // ToolTip = 'Specifies the value of the Année field.';
                    ApplicationArea = all;
                }
                field("Month"; Rec."Month")
                {
                    // ToolTip = 'Specifies the value of the Mois field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Month Name"; Rec."Month Name")
                {
                    // ToolTip = 'Specifies the value of the Nom du mois field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Consumption Amount"; -(Rec."Consumption Amount"))
                {
                    // ToolTip = 'Specifies the value of the Consumption Amount field.', Comment = '%';
                    ApplicationArea = all;
                }
                // field(Variance; Rec.Variance)
                // {
                //     // ToolTip = 'Specifies the value of the Écart field.', Comment = '%';
                // }

            }
        }
    }
}