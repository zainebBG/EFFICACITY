codeunit 50101 "ALMSub_Functions"
{

    procedure GetNoSeriesCode(): Code[20]
    var
        NoSeriesCode: Code[20];
    begin
        GeneralLedgerSetup.get;
        NoSeriesCode := GeneralLedgerSetup."Subventions No. Series";
        exit(NoSeriesCode);
    end;

    procedure ValidateSubventionLineBudget(NewSubventionLine: Record "ALMSub_Subvention Budget Line")
    var
        Subvention: Record ALMSub_Subvention;
        SubventionLine: Record "ALMSub_Subvention Budget Line";
        TotalPlanned: Decimal;
    begin
        // Vérifier que la subvention existe et est approuvée
        if not Subvention.Get(NewSubventionLine."Subvention No.") then
            Error('Subvention not found.');

        if not (Subvention.Status = Subvention.Status::Approved) and (Subvention.Status = Subvention.Status::InProgress) then
            Error('The budget can only be changed if the Subvention is approved or in progress.');

        // Vérifier que la date est dans la période d'éligibilité
        if (NewSubventionLine."Consumption Date" <> 0D) AND ((NewSubventionLine."Consumption Date" < Subvention."Receipt Date") or
           (NewSubventionLine."Consumption Date" > Subvention."End Date")) then
            Error('The planning date must fall within the eligibility period.');

        // Vérifier que la ligne est correctement dimensionnée
        if NewSubventionLine."Dimension Set ID" = 0 then
            Error('An analytical allocation is mandatory for each budget line.');

        // Calcul du total déjà budgété (hors ligne courante si modification)
        SubventionLine.Reset();
        SubventionLine.SetRange("Subvention No.", NewSubventionLine."Subvention No.");
        if NewSubventionLine."Line No." <> 0 then
            SubventionLine.SetFilter("Line No.", '<>%1', NewSubventionLine."Line No.");

        if SubventionLine.FindSet() then
            repeat
                TotalPlanned += SubventionLine."Consumed Amount";
            until SubventionLine.Next() = 0;

        TotalPlanned += NewSubventionLine."Consumed Amount";

        // Vérifier dépassement
        if TotalPlanned > Subvention."Total Budget" then
            Error('The total budgeted amount exceeds the authorized Subvention amount (%1 > %2).',
                  TotalPlanned, Subvention."Total Budget");
    end;

    procedure CopySubventionDimSetID(var SubventionLine: Record "ALMSub_Subvention Budget Line")
    var
        SubventionHeader: Record ALMSub_Subvention;
    begin
        if SubventionHeader.Get(SubventionLine."Subvention No.") then
            SubventionLine."Dimension Set ID" := SubventionHeader."Dimension Set ID";
    end;

    // procedure GenerateSchedule(var Subvention: Record ALMSub_Subvention)
    // var
    //     ScheduleLine: Record "Subvention Schedule Line";
    //     StartDate: Date;
    //     EndDate: Date;
    //     PeriodStart: Date;
    //     PeriodEnd: Date;
    //     DurationMonths: Integer;
    //     i: Integer;
    //     MonthlyAmount: Decimal;
    //     LineID: Integer;
    // begin
    //     // Validation préalable
    //     if Subvention."Subvention Duration (Years)" <= 0 then
    //         Error('Durée de subvention invalide.');

    //     if Subvention."Receipt Date" = 0D then
    //         Error('Date d''approbation manquante.');

    //     // Suppression des anciennes lignes si existantes
    //     ScheduleLine.Reset();
    //     ScheduleLine.SetRange("Subvention No.", Subvention."Subvention No.");
    //     if ScheduleLine.FindFirst() then
    //         ScheduleLine.DeleteAll();

    //     DurationMonths := Round(Subvention."Subvention Duration (Years)" * 12, 1);
    //     //MonthlyAmount := Round(Subvention."Total Amount" / DurationMonths, 0.01);

    //     StartDate := Subvention."Receipt Date";
    //     LineID := 10000;

    //     for i := 1 to DurationMonths do begin
    //         PeriodStart := StartDate;
    //         PeriodEnd := CalcDate('<CM>', PeriodStart);

    //         ScheduleLine.Init();
    //         ScheduleLine.Validate("Line No.", LineID);
    //         ScheduleLine.Validate("Period No.", i);
    //         ScheduleLine.Validate("Start Date", PeriodStart);
    //         // ScheduleLine.Validate("Consumed Amount", MonthlyAmount);
    //         ScheduleLine.Insert();
    //         if ScheduleLine."Period No." = 1 then begin
    //             // ScheduleLine.Validate("Consumed Amount", Subvention."Disbursed Amount");
    //             ScheduleLine.Validate("Accepted Percentage", Subvention."Accepted Percentage");
    //             ScheduleLine.Modify();
    //         end;
    //         StartDate := CalcDate('+1M', StartDate);
    //         LineID += 10000;
    //     end;
    // end;

    // procedure Load()
    // var
    //     Subvention: Record ALMSub_Subvention;
    //     ScheduleLine: Record "Subvention Schedule Line";
    //     BudgetLine: Record "ALMSub_Subvention Budget Line";
    //     Summary: Record "Subvention Period Summary";
    //     TempBudgetLine: Record "ALMSub_Subvention Budget Line";
    //     PeriodList: List of [Integer];
    //     SubventionNo: Code[20];
    //     CurrRemaining: Decimal;
    //     CurrReceived: Decimal;
    //     PeriodNo: Integer;
    //     SortedSchedule: Record "Subvention Schedule Line";
    //     Budgeted: Decimal;
    //     Consumed: Decimal;
    // begin
    //     Summary.DeleteAll();

    //     if Subvention.FindSet() then
    //         repeat
    //             SubventionNo := Subvention."Subvention No.";
    //             CurrRemaining := 0;
    //             CurrReceived := 0;
    //             // Trier les périodes
    //             ScheduleLine.Reset();
    //             ScheduleLine.SetRange("Subvention No.", SubventionNo);
    //             ScheduleLine.Ascending(true);
    //             ScheduleLine.SetCurrentKey("Period No.");

    //             if ScheduleLine.FindSet() then
    //                 repeat
    //                     PeriodNo := ScheduleLine."Period No.";

    //                     // Agréger les lignes budgetaires correspondantes
    //                     Budgeted := 0;
    //                     Consumed := 0;
    //                     TempBudgetLine.Reset();
    //                     TempBudgetLine.SetRange("Subvention No.", SubventionNo);
    //                     TempBudgetLine.SetRange("Period No.", PeriodNo);
    //                     if TempBudgetLine.FindSet() then
    //                         repeat
    //                             //Budgeted += TempBudgetLine."Budget Amount";
    //                             Consumed += TempBudgetLine."Consumed Amount";
    //                         until TempBudgetLine.Next() = 0;

    //                     // Calcul du montant restant
    //                     if PeriodNo > 1 then
    //                         CurrReceived += ScheduleLine."Received Amount"
    //                     else
    //                         CurrReceived := ScheduleLine."Received Amount";

    //                     if PeriodNo = 1 then
    //                         CurrRemaining := CurrReceived - TempBudgetLine."Consumed Amount"
    //                     else
    //                         CurrRemaining := CurrRemaining - Consumed + CurrReceived;


    //                     Summary.Init();
    //                     Summary."Subvention No." := SubventionNo;
    //                     Summary."Period No." := PeriodNo;
    //                     // Summary."Scheduled Amount" := ScheduleLine."Scheduled Amount";
    //                     Summary."Received Amount" := CurrReceived;
    //                     Summary."Budgeted Amount" := Budgeted;
    //                     Summary."Consumed Amount" := Consumed;
    //                     Summary."Remaining Amount" := CurrRemaining;
    //                     ScheduleLine."Remaining Amount" := CurrRemaining;
    //                     ScheduleLine.Modify();
    //                     Summary.Insert();
    //                 until ScheduleLine.Next() = 0;
    //         until Subvention.Next() = 0;
    // end;

    procedure InsertSubventionJobLedgerEntry(JobLedgerEntry: Record "Job Ledger Entry")
    var
        Summary: Record "Subvention Job Summary";
        TotAmount: Decimal;
        JobLedgerEntry_: Record "Job Ledger Entry";
    begin
        if JobLedgerEntry."Job No." = '' then
            exit;

        TotAmount := 0;
        JobLedgerEntry_.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Sale);
        JobLedgerEntry_.SetRange("Job No.", JobLedgerEntry."Job No.");
        JobLedgerEntry_.SetRange("Global Dimension 1 Code", JobLedgerEntry."Global Dimension 1 Code");
        JobLedgerEntry_.SetRange("Global Dimension 2 Code", JobLedgerEntry."Global Dimension 2 Code");
        IF JobLedgerEntry_.FindSet() then
            repeat
                TotAmount += JobLedgerEntry_."Line Amount";
            until JobLedgerEntry_.Next() = 0;

        if not Summary.Get(JobLedgerEntry."Job No.") then begin
            Summary.Init();
            Summary."Job No." := JobLedgerEntry."Job No.";
            Summary.Description := JobLedgerEntry.Description;
            Summary."Global Dimension 1 Code" := JobLedgerEntry."Global Dimension 1 Code";
            Summary."Global Dimension 2 Code" := JobLedgerEntry."Global Dimension 2 Code";
            Summary."Invoiced Amount" := TotAmount;
            Summary.Insert();
        end else begin
            Summary.DeleteAll();
            Summary.Init();
            Summary."Job No." := JobLedgerEntry."Job No.";
            Summary.Description := JobLedgerEntry.Description;
            Summary."Global Dimension 1 Code" := JobLedgerEntry."Global Dimension 1 Code";
            Summary."Global Dimension 2 Code" := JobLedgerEntry."Global Dimension 2 Code";
            Summary."Invoiced Amount" := TotAmount;
            Summary.Insert();
        end;
    end;

    // procedure InsertJobTaskLine(JobPlanningLine: Record "Job Planning Line")
    // var
    //     Summary: Record "Subvention Job Summary";
    //     Summary_: Record "Subvention Job Summary";
    //     TotCost: Decimal;
    //     JobPlanningLine_: Record "Job Planning Line";
    //     Job: Record "Job";
    // begin
    //     if JobPlanningLine."Job No." = '' then
    //         exit;
    //     job.reset();
    //     Job.get(JobPlanningLine."Job No.");

    //     Summary_.Reset();
    //     if Summary_.Get(JobPlanningLine."Job No.", JobPlanningLine."Subvention No.") then
    //         if Summary_."Subvention No." <> JobPlanningLine."Subvention No." then
    //             Summary_.Delete();

    //     TotCost := 0;
    //     JobPlanningLine_.SetRange("Line Type", JobPlanningLine."Line Type"::Budget);
    //     JobPlanningLine_.SetRange("Job No.", JobPlanningLine."Job No.");
    //     JobPlanningLine_.SetRange("Subvention No.", JobPlanningLine."Subvention No.");
    //     IF JobPlanningLine_.FindSet() then
    //         repeat
    //             JobPlanningLine.CalcFields("Subvention No.");
    //             Summary.Reset();
    //             if not Summary.Get(JobPlanningLine."Job No.", JobPlanningLine."Subvention No.") then begin
    //                 Summary.Init();
    //                 Summary."Job No." := JobPlanningLine."Job No.";
    //                 Summary."Subvention No." := JobPlanningLine."Subvention No.";
    //                 Summary.Description := Job.Description;
    //                 Summary."Global Dimension 1 Code" := JobPlanningLine."Global Dimension 1 Code";
    //                 Summary."Global Dimension 2 Code" := JobPlanningLine."Global Dimension 2 Code";
    //                 Summary."Budget Amount" := JobPlanningLine_."Total Cost (LCY)";
    //                 Summary.Insert();
    //             end else begin
    //                 Summary."Job No." := JobPlanningLine."Job No.";
    //                 Summary.Description := Job.Description;
    //                 Summary."Global Dimension 1 Code" := JobPlanningLine."Global Dimension 1 Code";
    //                 Summary."Subvention No." := JobPlanningLine."Subvention No.";
    //                 Summary."Global Dimension 2 Code" := JobPlanningLine."Global Dimension 2 Code";
    //                 Summary."Budget Amount" := JobPlanningLine_."Total Cost (LCY)";
    //                 Summary.Modify();
    //             end;
    //         until JobPlanningLine_.Next() = 0;
    // end;

    procedure FillOverviewFromSubvention(SubventionNo: Code[20]; StartDate: Date; DurationInYears: Integer; Dim1: Code[20]; Dim2: Code[20])
    var
        JLE: Record "Job Planning Line";
        Overview: Record "Subvention Monthly Overview";
        TempDate: Date;
        PeriodNum: Integer;
        Year: Integer;
        Month: Integer;
        MonthName: Text[20];
        TotCost: Decimal;
    begin
        // Effacer uniquement les données liées à cette subvention
        Overview.SetRange("Subvention No.", SubventionNo);
        if Overview.FindSet() then
            repeat
                Overview.Delete();
            until Overview.Next() = 0;

        // Générer les périodes mensuelles à partir de la date de début
        TempDate := StartDate;
        for PeriodNum := 1 to DurationInYears * 12 do begin
            Year := Date2DMY(TempDate, 3);
            Month := Date2DMY(TempDate, 2);
            MonthName := GetMonthName(Month);

            Overview.Init();
            Overview."Subvention No." := SubventionNo;
            Overview."Period" := PeriodNum;
            Overview.Year := Year;
            Overview.Month := Month;
            Overview."Month Name" := MonthName;
            Overview."Global Dimension 1 Code" := Dim1;
            Overview.Insert();
            TempDate := CalcDate('<1M>', TempDate);
        end;

        // Lire les tâches projet et alimenter les consommations
        JLE.Reset();
        if Dim1 <> '' then
            JLE.SetRange("Global Dimension 1 Code", Dim1);
        if Dim2 <> '' then
            JLE.SetRange("Global Dimension 2 Code", Dim2);

        if JLE.FindSet() then
            repeat
                if JLE."Document Date" = 0D then
                    continue;

                Year := Date2DMY(JLE."Document Date", 3);
                Month := Date2DMY(JLE."Document Date", 2);
                PeriodNum := (Year - Date2DMY(StartDate, 3)) * 12 + (Month - Date2DMY(StartDate, 2)) + 1;

                if PeriodNum > 0 then begin
                    TotCost := JLE."Total Cost (LCY)";
                    Overview.Reset();
                    Overview.SetRange("Subvention No.", SubventionNo);
                    Overview.SetRange(Year, Year);
                    Overview.SetRange(Month, Month);
                    if Overview.FindFirst() then begin
                        Overview."Consumption Amount" += TotCost;
                        Overview.CalcFields("Total Amount");
                        Overview."Variance" := Overview."Total Amount" - Overview."Consumption Amount";
                        Overview.Modify();
                    end;
                end;
            until JLE.Next() = 0;
    end;

    procedure GetMonthName(M: Integer): Text[20]
    begin
        case M of
            1:
                exit('Janvier');
            2:
                exit('Février');
            3:
                exit('Mars');
            4:
                exit('Avril');
            5:
                exit('Mai');
            6:
                exit('Juin');
            7:
                exit('Juillet');
            8:
                exit('Août');
            9:
                exit('Septembre');
            10:
                exit('Octobre');
            11:
                exit('Novembre');
            12:
                exit('Décembre');
        end;
    end;

    procedure GenerateExcel()
    var
        Customer: Record Customer;
        ExcelBuffer: Record "Excel Buffer";
    begin
        ExcelBuffer.DeleteAll();
        ExcelBuffer.CreateNewBook('Clients');

        // En-têtes
        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn('No.', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Nom', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Ville', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);

        // Données
        if Customer.FindSet() then
            repeat
                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn(Customer."No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Customer.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(Customer.City, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
            until Customer.Next() = 0;

        ExcelBuffer.WriteSheet('Clients', CompanyName, UserId);
        ExcelBuffer.CloseBook();
        ExcelBuffer.OpenExcel();
    end;

    procedure GeneratePivotExcel(SubventionNo: Code[20])
    var
        ExcelBuffer: Record "Excel Buffer";
        Overview: Record "Subvention Monthly Overview";
        MonthNames: array[12] of Text[20];
        RowNo: Integer;
        ColNo: Integer;
        StartYear: Integer;
        StartMonth: Integer;
        EndYear: Integer;
        EndMonth: Integer;
        CurrYear: Integer;
        CurrMonth: Integer;
    begin
        ExcelBuffer.DeleteAll();

        // ✅ Définir les colonnes Excel avant toute insertion
        ExcelBuffer.CreateNewBook('Aperçu Subvention Pivot');
        ExcelBuffer.AddColumn('Subvention No.', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Période', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Type', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Montant', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);

        InitMonthNames(MonthNames);

        // Déterminer les limites de période pour la subvention
        Overview.SetRange("Subvention No.", SubventionNo);
        if not Overview.FindFirst() then
            Error('Aucune donnée trouvée pour la subvention %1', SubventionNo);

        StartYear := Overview.Year;
        StartMonth := Overview.Month;
        Overview.FindLast();
        EndYear := Overview.Year;
        EndMonth := Overview.Month;

        // En-têtes
        RowNo := 1;
        RowNo += 1;
        CurrYear := StartYear;
        CurrMonth := StartMonth;

        repeat
            Overview.SetRange(Year, CurrYear);
            Overview.SetRange(Month, CurrMonth);
            if Overview.FindFirst() then begin
                Overview.CalcFields("Total Amount");
                AddRow(ExcelBuffer, RowNo, SubventionNo, MonthNames[CurrMonth] + ' ' + Format(CurrYear), 'Planifié', Overview."Total Amount");
                AddRow(ExcelBuffer, RowNo, SubventionNo, MonthNames[CurrMonth] + ' ' + Format(CurrYear), 'Réalisé', Overview."Consumption Amount");
                AddRow(ExcelBuffer, RowNo, SubventionNo, MonthNames[CurrMonth] + ' ' + Format(CurrYear), 'Écart', Overview."Variance");
            end;
            if CurrMonth = 12 then begin
                CurrMonth := 1;
                CurrYear += 1;
            end else
                CurrMonth += 1;
        until (CurrYear > EndYear) or ((CurrYear = EndYear) and (CurrMonth > EndMonth));

        //
        ExcelBuffer.WriteSheet('Data', CompanyName, UserId);
        ExcelBuffer.CloseBook();
        ExcelBuffer.OpenExcel();
    end;

    local procedure AddRow(var ExcelBuffer: Record "Excel Buffer"; var RowNo: Integer; GrantID: Code[20]; PeriodLabel: Text; MeasureType: Text; Amount: Decimal)
    begin
        ExcelBuffer.Init();
        ExcelBuffer."Row No." := RowNo;
        ExcelBuffer."Column No." := 1;
        ExcelBuffer."Cell Value as Text" := GrantID;
        ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Text;
        ExcelBuffer.Insert();

        ExcelBuffer.Init();
        ExcelBuffer."Row No." := RowNo;
        ExcelBuffer."Column No." := 2;
        ExcelBuffer."Cell Value as Text" := PeriodLabel;
        ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Text;
        ExcelBuffer.Insert();

        ExcelBuffer.Init();
        ExcelBuffer."Row No." := RowNo;
        ExcelBuffer."Column No." := 3;
        ExcelBuffer."Cell Value as Text" := MeasureType;
        ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Text;
        ExcelBuffer.Insert();

        ExcelBuffer.Init();
        ExcelBuffer."Row No." := RowNo;
        ExcelBuffer."Column No." := 4;
        ExcelBuffer."Cell Value as Text" := Format(Amount);
        ExcelBuffer."Cell Type" := ExcelBuffer."Cell Type"::Number;
        ExcelBuffer.Insert();

        RowNo += 1;
    end;

    local procedure InitMonthNames(var MonthNames: array[12] of Text[20])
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


    // Procedure ApproveLinesInaBatch()
    // var
    //     TimeSheetHeader: Record "Time Sheet Header";
    // begin
    //     if not CheckResourceEmployment(RefActionType::Approve, TimeSheetHeader."Resource No.") then
    //         if TimeSheetApprovalMgt.ConfirmAction(RefActionType::Approve) then
    //             Process(RefActionType::Approve);
    // end;

    // Procedure CheckResourceEmployment(ActionType: Option Submit,Reopen,Approve,ReopenApproved,Reject; ResourceNo: Code[20]; Resource: Record Resource): Boolean
    // var
    //     TimeSheetCard: Page "Time Sheet Card";
    // begin
    //     if Resource.Get(ResourceNo) then
    //         if Resource."Employment Date" <> 0D then
    //             if Resource."Employment Date" > Rec."Starting Date" then begin
    //                 if Confirm(EmploymentQst, false, Rec."No.", Resource."Employment Date") then
    //                     Process(ActionType);
    //                 exit(true);
    //             end;

    //     exit(false)
    // end;

    // procedure Process(ActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject)
    // var
    //     TimeSheetLine: Record "Time Sheet Line";
    //     TimeSheetAction: Enum "Time Sheet Action";
    // begin
    //     FilterAllLines(TimeSheetLine, ActionType);

    //     if TimeSheetLine.FindSet() then
    //         repeat
    //             TimeSheetApprovalMgt.ProcessAction(TimeSheetLine, ActionType);
    //         until TimeSheetLine.Next() = 0
    //     else begin
    //         case ActionType of
    //             RefActionType::Submit:
    //                 TimeSheetAction := TimeSheetAction::Submit;
    //             RefActionType::ReopenSubmitted:
    //                 TimeSheetAction := TimeSheetAction::"Reopen Submitted";
    //             RefActionType::Approve:
    //                 TimeSheetAction := TimeSheetAction::Approve;
    //             RefActionType::ReopenApproved:
    //                 TimeSheetAction := TimeSheetAction::"Reopen Approved";
    //             RefActionType::Reject:
    //                 TimeSheetAction := TimeSheetAction::Reject;
    //         end;
    //         TimeSheetApprovalMgt.NoTimeSheetLinesToProcess(TimeSheetAction);
    //     end;
    // end;

    // procedure FilterAllLines(var TimeSheetLine: Record "Time Sheet Line"; ActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject)
    // begin
    //     TimeSheetLine.SetRange("Time Sheet No.", Rec."No.");
    //     TimeSheetMgt.FilterAllTimeSheetLines(TimeSheetLine, ActionType);
    // end;


    var
        ExcelBuffer: Record "Excel Buffer";
        RefActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject;
        TimeSheetApprovalMgt: Codeunit "Time Sheet Approval Management";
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
        GeneralLedgerSetup: Record "General Ledger Setup";
}