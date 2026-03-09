tableextension 50104 "G/L Entry Ext" extends "G/L Entry"
{
    fields
    {
        field(50100; "Subvention No."; Code[20])
        {
            Caption = 'Subvention No.';
            TableRelation = ALMSub_Subvention."Subvention No.";
            DataClassification = CustomerContent;
        }
    }
}