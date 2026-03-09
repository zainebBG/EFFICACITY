pageextension 50106 "Time Sheet Card Ext" extends "Time Sheet Card"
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
                Editable = false;
            }
            field("Posted Exists"; Rec."Posted Exists")
            {
                ApplicationArea = all;
                Caption = 'Posted Exists';
                Visible = true;
                Editable = true;
            }
        }
        // modify(TimeSheetLines)
        // {
        //     SubPageLink = "Time Sheet No." = field("No.");
        // }
    }
}