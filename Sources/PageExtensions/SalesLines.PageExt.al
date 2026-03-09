pageextension 50121 SalesLinesExt extends "Sales Lines"
{
    layout
    {
        // Example: Adding a new field to the existing layout
        addafter("Reserved Qty. (Base)")
        {
            field("Qty. to Invoice1"; Rec."Qty. to Invoice")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("Quantity Invoiced"; Rec."Quantity Invoiced")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("Planned Shipment Date"; Rec."Planned Shipment Date")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("Final Invoiced Date"; Rec."Final Invoiced Date")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }
}