pageextension 50114 "Sales Order Subform Ext" extends "Sales Order Subform"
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