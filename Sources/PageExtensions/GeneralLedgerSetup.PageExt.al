pageextension 50100 "ALMFFGeneral Ledger Setup Ext" extends "General Ledger Setup"
{
    layout
    {

        addafter("Gen. Journal Templates")
        {
            group("Subvention Setup")
            {
                field("Subventions No. Series"; Rec."Subventions No. Series")
                {
                    ApplicationArea = All;
                    Caption = 'Subventions No. Series';
                    ToolTip = 'Specifies the value of the Subventions No. Series field.';
                }
                field("Posting Group Subvention 1"; Rec."Posting Group Subvention 1")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 2"; Rec."Posting Group Subvention 2")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 3"; Rec."Posting Group Subvention 3")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 4"; Rec."Posting Group Subvention 4")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 5"; Rec."Posting Group Subvention 5")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 6"; Rec."Posting Group Subvention 6")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 7"; Rec."Posting Group Subvention 7")
                {
                    ApplicationArea = All;
                }
                field("Posting Group Subvention 8"; Rec."Posting Group Subvention 8")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}