page 50101 "Funding Organization Card"
{
    PageType = Card;
    SourceTable = "Funding Organization";
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Funding Organization';

    layout
    {

        area(content)
        {

            group(General)
            {
                field("Funding Organization No."; Rec."Funding Organization No.")
                {
                    ApplicationArea = All;
                    Caption = 'Funding Organization No.';
                }
                field("Funding Organization Desc"; Rec."Funding Organization Desc")
                {
                    ApplicationArea = All;
                    Caption = 'Funding Organization Description';
                }
                field("Shortcut Dimension 5 Code"; Rec."Shortcut Dimension 5 Code")
                {
                    ApplicationArea = All;
                }
                field("Duration (Years)"; Rec."Duration (Years)")
                {
                    ApplicationArea = All;
                    Caption = 'Duration (Years)';
                }
                field("Subvention Type"; Rec."Subvention Type")
                {
                    ApplicationArea = All;
                    Caption = 'Subvention Type';
                }
                field("Cumulative Amount"; Rec."Cumulative Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Cumulative Amount';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(PostInstallment)
            {
                Caption = 'Post Installment';
                Image = Post;
                trigger OnAction()
                var
                    Functions: Codeunit ALMSub_Functions;
                begin


                end;
            }
        }
    }
    var
        Functions: Codeunit ALMSub_Functions;
}
