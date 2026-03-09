tableextension 50103 "GenJournalLineExt" extends "Gen. Journal Line"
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

    var
        TEST: Codeunit "Gen. Jnl.-Post Line";
}