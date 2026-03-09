tableextension 50110 "Sales Shipment Line Ext" extends "Sales Shipment Line"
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