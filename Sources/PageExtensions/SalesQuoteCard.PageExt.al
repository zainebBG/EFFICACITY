pageextension 50117 "Sales Quote Ext" extends "Sales Quote"
{
    layout
    {
        addafter("Requested Delivery Date")
        {
            field("Promised Delivery Date"; Rec."Promised Delivery Date")
            {
                ApplicationArea = all;
            }
        }
    }
}