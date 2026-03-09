report 50101 "Subvention Pivot Dynamic"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = Excel;
    ExcelLayout = './Sources/Reports/GrantPivotBufferLayoutTEST1.xlsx';

    dataset
    {
        dataitem(Buffer; "Subvention Monthly Overview")
        {
            column(SubventionNo; "Subvention No.") { }
            column(Period; Period) { }
            column(Year; Year) { }
            column(Month; Month) { }
            column(Month_Name; "Month Name") { }
            column(Scheduled_Amount; Calcfields("Total Amount")) { }
            column(Consumption_Amount; "Consumption Amount") { }

            column(Variance; Variance) { }
            trigger OnAfterGetRecord()
            begin
                // Set the column name based on the month
                case Month of
                    1:
                        "Month Name" := 'January';
                    2:
                        "Month Name" := 'February';
                    3:
                        "Month Name" := 'March';
                    4:
                        "Month Name" := 'April';
                    5:
                        "Month Name" := 'May';
                    6:
                        "Month Name" := 'June';
                    7:
                        "Month Name" := 'July';
                    8:
                        "Month Name" := 'August';
                    9:
                        "Month Name" := 'September';
                    10:
                        "Month Name" := 'October';
                    11:
                        "Month Name" := 'November';
                    12:
                        "Month Name" := 'December';
                end;


            end;
        }
    }

    // trigger OnPreReport()
    // var
    //     GrantEntry: Record "Subvention Monthly Overview";
    //     TempBuffer: Record "Subvention Pivot Buffer" temporary;
    //     StartDate: Date;
    //     EndDate: Date;
    //     PeriodDate: Date;
    //     MonthText: Text[20];
    //     PeriodYear: Integer;
    //     MonthLabel_: Text[20];
    //     Month: Integer;
    // begin
    //     // Récupérer la période
    //     GrantEntry.SetFilter("Subvention No.", "Buffer"."Subvention No.");
    //     if GrantEntry.FindFirst() then begin
    //         StartDate := DMY2Date(1, GrantEntry.Month, GrantEntry.Year);
    //         GrantEntry.FindLast();
    //         EndDate := DMY2Date(1, GrantEntry.Month, GrantEntry.Year);

    //         PeriodDate := StartDate;
    //         Month := 0;
    //         PeriodYear := 0;
    //         MonthLabel_ := '';

    //         while PeriodDate <= EndDate do begin
    //             Month := Date2DMY(PeriodDate, 2);
    //             PeriodYear := Date2DMY(PeriodDate, 3);
    //             MonthLabel_ := Function.GetMonthName(Month);

    //             GrantEntry.SetRange(Year, PeriodYear);
    //             GrantEntry.SetRange(Month, Date2DMY(PeriodDate, 2));
    //             if GrantEntry.FindFirst() then begin
    //                 TempBuffer.Init();
    //                 TempBuffer."Subvention No." := GrantEntry."Subvention No.";
    //                 TempBuffer."Month Label" := MonthLabel_;
    //                 TempBuffer.Year := PeriodYear;
    //                 TempBuffer."Measure Type" := TempBuffer."Measure Type"::Planifié;
    //                 TempBuffer.Amount := GrantEntry."Scheduled Amount";
    //                 TempBuffer.Insert();

    //                 TempBuffer.Init();
    //                 TempBuffer."Subvention No." := GrantEntry."Subvention No.";
    //                 TempBuffer."Month Label" := MonthLabel_;
    //                 TempBuffer.Year := PeriodYear;
    //                 TempBuffer."Measure Type" := TempBuffer."Measure Type"::Réalisé;
    //                 TempBuffer.Amount := GrantEntry."Consumption Amount";
    //                 TempBuffer.Insert();

    //                 TempBuffer.Init();
    //                 TempBuffer."Subvention No." := GrantEntry."Subvention No.";
    //                 TempBuffer."Month Label" := MonthLabel_;
    //                 TempBuffer.Year := PeriodYear;
    //                 TempBuffer."Measure Type" := TempBuffer."Measure Type"::Écart;
    //                 TempBuffer.Amount := GrantEntry."Variance";
    //                 TempBuffer.Insert();
    //             end;

    //             PeriodDate := CalcDate('+1M', PeriodDate);
    //         end;

    //         Buffer.Reset();
    //         Buffer.Copy(TempBuffer);
    //     end;
    // end;

    var
        Function: Codeunit ALMSub_Functions;
}
