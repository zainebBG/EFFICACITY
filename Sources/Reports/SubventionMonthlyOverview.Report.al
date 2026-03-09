report 50100 "Subvention Monthly Overview"
{
    ProcessingOnly = true;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(Overview; "Subvention Monthly Overview")
        {
            RequestFilterFields = "Subvention No.";
        }
    }

    var
        ExcelBuffer: Record "Excel Buffer";
        GrantID: Code[20];
        MonthNames: array[12] of Text[20];
        SubHeaders: array[3] of Text[30];
        RowNo: Integer;
        ColumnIndex: Integer;
        ColumnMap: array[400] of Integer;
        i: Integer;
        s: Integer;
        k: Integer;
        MaxYear: Integer;
        MinYear: Integer;
        YearKey: Integer;
        MonthKey: Integer;
        Entry: Record "Subvention Monthly Overview";
        Entry_: Record "Subvention Monthly Overview";

    trigger OnPostReport()
    var
        Outstream: OutStream;
        TempBlob: Codeunit "Temp Blob";
    begin
        ExcelBuffer.DeleteAll();
        InitMonthNames();
        SubHeaders[1] := 'Consommé';
        SubHeaders[2] := 'Planifié';
        SubHeaders[3] := 'Écart';
        RowNo := 1;
        ColumnIndex := 1;

        GrantID := Overview."Subvention No.";

        // Déterminer les années min et max
        MinYear := 9999;
        MaxYear := 0;
        Entry.Reset();
        Entry.SetRange("Subvention No.", GrantID);
        if Entry.FindSet() then
            repeat
                if Entry.Year < MinYear then
                    MinYear := Entry.Year;
                if Entry.Year > MaxYear then
                    MaxYear := Entry.Year;
            until Entry.Next() = 0;

        // Définir les colonnes Excel avec suivi d'index
        ExcelBuffer.AddColumn('Subvention No.', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ColumnMap[1] := ColumnIndex;
        ColumnIndex += 1;

        for YearKey := MinYear to MaxYear do
            for MonthKey := 1 to 12 do
                for s := 1 to 3 do begin
                    ExcelBuffer.AddColumn(Format(YearKey) + ' ' + MonthNames[MonthKey] + ' ' + SubHeaders[s], false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                    ColumnMap[ColumnIndex] := ColumnIndex;
                    ColumnIndex += 1;
                end;

        // Lignes de données
        RowNo := 2;
        AddExcelCell(RowNo, ColumnMap[1], GrantID);
        ColumnIndex := 2;

        for YearKey := MinYear to MaxYear do
            for MonthKey := 1 to 12 do begin
                Entry_.Reset();
                Entry_.SetRange("Subvention No.", GrantID);
                Entry_.SetRange(Year, YearKey);
                Entry_.SetRange(period, MonthKey);
                if Entry_.FindFirst() then begin
                    Entry_.Calcfields("Total Amount");
                    AddExcelCell(RowNo, ColumnMap[ColumnIndex], Format(Entry_."Consumption Amount"));
                    AddExcelCell(RowNo, ColumnMap[ColumnIndex + 1], Format(Entry_."Total Amount"));
                    AddExcelCell(RowNo, ColumnMap[ColumnIndex + 2], Format(Entry_."Variance"));
                end else begin
                    AddExcelCell(RowNo, ColumnMap[ColumnIndex], '');
                    AddExcelCell(RowNo, ColumnMap[ColumnIndex + 1], '');
                    AddExcelCell(RowNo, ColumnMap[ColumnIndex + 2], '');
                end;
                ColumnIndex += 3;
            end;

        if ExcelBuffer.IsEmpty then
            Error('Aucune donnée Excel générée. Vérifiez les filtres ou les données.');

        ExcelBuffer.CreateNewBook('Aperçu Subvention');
        ExcelBuffer.WriteSheet('Vue Mensuelle', CompanyName, UserId);
        ExcelBuffer.CloseBook();
        //ExcelBuffer.OpenExcel();
        TempBlob.CreateOutStream(Outstream);
        ExcelBuffer.SaveToStream(Outstream, true);
    end;

    local procedure AddExcelCell(Row: Integer; Col: Integer; TextValue: Text)
    begin
        ExcelBuffer.Reset();
        ExcelBuffer.Init();
        ExcelBuffer."Row No." := Row;
        ExcelBuffer."Column No." := Col;
        ExcelBuffer."Cell Value as Text" := TextValue;
        ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Text;
        ExcelBuffer.Insert(true);
    end;


    local procedure InitMonthNames()
    begin
        MonthNames[1] := 'Janvier';
        MonthNames[2] := 'Février';
        MonthNames[3] := 'Mars';
        MonthNames[4] := 'Avril';
        MonthNames[5] := 'Mai';
        MonthNames[6] := 'Juin';
        MonthNames[7] := 'Juillet';
        MonthNames[8] := 'Août';
        MonthNames[9] := 'Septembre';
        MonthNames[10] := 'Octobre';
        MonthNames[11] := 'Novembre';
        MonthNames[12] := 'Décembre';
    end;
}