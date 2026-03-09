pageextension 50108 CashReceiptExt extends "Cash Receipt Journal"
{
    layout
    {
        addafter(Description)
        {
            field("Subvention No."; Rec."Subvention No.")
            {
                ApplicationArea = all;
                Caption = 'N° Subvention';
                Visible = false;
            }
        }
    }
}