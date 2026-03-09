page 50104 "ALMSub_Subvention List"
{
    PageType = List;
    SourceTable = "ALMSub_Subvention";
    ApplicationArea = All;
    CardPageId = "ALMSub_Subvention Card";
    UsageCategory = Administration;
    Caption = 'Subvention List';
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Grant No."; Rec."Subvention No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Subvention No. field.';
                }
                field("Grant Name"; Rec."Subvention Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Subvention Name field.';
                }
                field("Funding Organization"; Rec."Funding Organization")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Funding Organization field.';
                }
                field(Status; Rec."Status")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Status field.';
                }
            }
        }
    }
}