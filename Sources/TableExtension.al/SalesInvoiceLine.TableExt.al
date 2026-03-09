tableextension 50109 "Sales Invoice Line Ext" extends "Sales Invoice Line"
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