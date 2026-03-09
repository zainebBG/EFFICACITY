tableextension 50112 "Sales Line Archive Ext" extends "Sales Line Archive"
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