pageextension 50118 "Posted Sales Shpt. ubform Ext" extends "Posted Sales Shpt. Subform"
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