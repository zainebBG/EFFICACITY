report 50104 TEST
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    Permissions = tabledata "G/L Entry" = rimd;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            trigger OnAfterGetRecord()
            begin
                "G/L Entry".SetRange("Journal Batch Name", 'PAIEMENT');
                "G/L Entry".SetRange("Journal Templ. Name", 'BANQUE');
                "G/L Entry".SetRange("Source Code", 'REPRISE');
                if "G/L Entry".FindSet() then
                    repeat
                        "G/L Entry"."Source Code" := 'BANKSG';
                        "G/L Entry".Modify();
                    until "G/L Entry".Next() = 0;
            end;
        }

    }
}