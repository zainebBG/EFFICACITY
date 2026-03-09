page 50114 "Funding Organization List"
{
    PageType = List;
    SourceTable = "Funding Organization";
    ApplicationArea = All;
    CardPageId = "Funding Organization Card";
    UsageCategory = Lists;
    Caption = 'Funding Organization';

    layout
    {

        area(content)
        {

            repeater(GroupName)
            {
                field("Funding Organization No."; Rec."Funding Organization No.")
                {
                    ApplicationArea = All;
                    Caption = 'Funding Organization No.';
                    ToolTip = 'Specifies the funding organization number.';
                }
                field("Funding Organization Desc"; Rec."Funding Organization Desc")
                {
                    ApplicationArea = All;
                    Caption = 'Funding Organization Description';
                    ToolTip = 'Specifies the description of the funding organization.';
                }
                field("Duration (Years)"; Rec."Duration (Years)")
                {
                    ApplicationArea = All;
                    Caption = 'Duration (Years)';
                    ToolTip = 'Specifies the duration in years for the funding organization.';
                }
                field("Subvention Type"; Rec."Subvention Type")
                {
                    ApplicationArea = All;
                    Caption = 'Subvention Type';
                    ToolTip = 'Specifies the type of subvention associated with the funding organization.';
                }
            }
        }
    }
}
