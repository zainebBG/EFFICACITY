pageextension 50111 "Posted sales Invoice Sub Ext" extends "Posted Sales Invoice Subform"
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