pageextension 50112 "Sales Cr Memo Subform Ext" extends "Sales Cr. Memo Subform"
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