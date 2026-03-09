pageextension 50110 "Posted Sales CrMemo Sub Ext" extends "Posted Sales Cr. Memo Subform"
{
    layout
    {
        addafter("Unit of Measure")
        {
            field("Final Invoiced Date"; Rec."Final Invoiced Date")
            {
                ApplicationArea = all;
            }
        }
    }
}