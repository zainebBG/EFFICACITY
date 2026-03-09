tableextension 50111 "Sales CrMemo Line Ext" extends "Sales Cr.Memo Line"
{
    fields
    {
        field(50100; "Final Invoiced Date"; Date)
        {
            Caption = 'Final Invoiced Date';
            DataClassification = CustomerContent;
        }
    }
}