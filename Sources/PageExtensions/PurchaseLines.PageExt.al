pageextension 50120 PurchaseLinesExt extends "Purchase Lines"
{
    layout
    {
        // Example: Adding a new field to the existing layout
        addafter("Reserved Qty. (Base)")
        {
            field("Qty. to Invoice"; Rec."Qty. to Invoice")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("Quantity Invoiced"; Rec."Quantity Invoiced")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("Promised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

}