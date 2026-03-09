pageextension 50116 "Sales Order Archive Sub Ext" extends "Sales Order Archive Subform"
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