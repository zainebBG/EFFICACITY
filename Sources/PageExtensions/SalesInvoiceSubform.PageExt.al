pageextension 50113 "Sales Invoice Subform Ext" extends "Sales Invoice Subform"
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