page 50102 "Setup Posting Group Subvention"
{
    PageType = List;
    SourceTable = "Setup Posting Group Subvention";
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Setup Posting Group Subvention';

    layout
    {
        area(content)
        {
            repeater(Group)
            {

                field("Dimension Code"; Rec."Dimension Code")
                {
                    ApplicationArea = all;
                }
                field("Code"; Rec."Code")
                {
                    ApplicationArea = all;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    ApplicationArea = all;
                }
                field("Global Posting Group No."; ReC."Global Posting Group No.")
                {
                    ApplicationArea = all;
                    Editable = true;
                }
                field("Last Modified Date Time"; Rec."Last Modified Date Time")
                {
                    ApplicationArea = all;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
