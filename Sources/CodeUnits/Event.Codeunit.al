codeunit 50100 EventCodeunit
{

    [EventSubscriber(ObjectType::Table, Database::"ALMSub_Subvention Budget Line", OnAfterInsertEvent, '', false, false)]
    local procedure SubventionLineOnBeforeInsert(var Rec: Record "ALMSub_Subvention Budget Line")
    begin
        Functions.ValidateSubventionLineBudget(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"ALMSub_Subvention Budget Line", 'OnAfterModifyEvent', '', false, false)]
    local procedure SubventionLineOnBeforeModify(var Rec: Record "ALMSub_Subvention Budget Line")
    begin
        Functions.ValidateSubventionLineBudget(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"ALMSub_Subvention Budget Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertSubventionLine(var Rec: Record "ALMSub_Subvention Budget Line")
    begin
        Functions.CopySubventionDimSetID(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"ALMSub_Subvention Budget Line", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifySubventionLine(var Rec: Record "ALMSub_Subvention Budget Line")
    begin
        Functions.CopySubventionDimSetID(Rec);
    end;

    [EventSubscriber(ObjectType::table, database::"G/L Entry", OnAfterCopyGLEntryFromGenJnlLine, '', false, false)]
    local procedure OnAfterCopyGLEntryFromGenJnlLine(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    var
        DimensenSetEntry: Record "Dimension Set Entry";
        GLSetup: Record "General Ledger Setup";
    begin
        GLEntry."Subvention No." := GenJournalLine."Subvention No.";
        GLSetup.Get();
        if DimensenSetEntry.Get(GenJournalLine."Dimension Set ID", GLSetup."Shortcut Dimension 5 Code") then
            GLEntry."Shortcut Dimension 5 Code" := DimensenSetEntry."Dimension Value Code";
    end;

    [EventSubscriber(ObjectType::Report, Report::"Create Time Sheets", OnResourceOnAfterGerRecordOnBeforeTimeSheetHeaderInsert, '', false, false)]
    local procedure OnResourceOnAfterGerRecordOnBeforeTimeSheetHeaderInsert(var TimeSheetHeader: Record "Time Sheet Header"; Resource: Record Resource)
    begin
        TimeSheetHeader."Resource Type" := Resource."Resource Type";
        TimeSheetHeader."Project Manager" := Resource."Project Manager";
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Time Sheet Management", OnCreateLinesFromJobPlanningOnBeforeTimeSheetLineInsert, '', false, false)]
    local procedure OnCreateLinesFromJobPlanningOnBeforeTimeSheetLineInsert(var TimeSheetLine: Record "Time Sheet Line"; var JobPlanningLine: Record "Job Planning Line");
    var
        TimeSheet_Header: Record "Time Sheet Header";
    begin
        // TimeSheet_Header.Init();
        // if TimeSheet_Header.Get(TimeSheetLine."Time Sheet No.") then
        //  //   TimeSheetLine."Resource Type" := TimeSheet_Header."Resource Type";
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Sales-Quote to Order", OnBeforeInsertSalesOrderLine, '', false, false)]
    local procedure OnBeforeInsertSalesOrderLine(var SalesOrderLine: Record "Sales Line"; SalesOrderHeader: Record "Sales Header"; SalesQuoteLine: Record "Sales Line"; SalesQuoteHeader: Record "Sales Header")
    begin
        SalesOrderLine."Final Invoiced Date" := SalesQuoteLine."Final Invoiced Date";
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Time Sheet Management", OnBeforeToTimeSheetLineInsert, '', false, false)]
    local procedure OnBeforeToTimeSheetLineInsert(var ToTimeSheetLine: Record "Time Sheet Line"; FromTimeSheetLine: Record "Time Sheet Line")
    begin
        if ToTimeSheetLine.Type = ToTimeSheetLine.Type::Job then begin
            ToTimeSheetLine."New Job No." := FromTimeSheetLine."Job No.";
            ToTimeSheetLine."New Job Task No." := FromTimeSheetLine."Job Task No.";
        end;
    end;

    // [EventSubscriber(ObjectType::Codeunit, codeunit::"Time Sheet Management", OnBeforeTimeSheetDetailInsert, '', false, false)]
    // local procedure OnBeforeTimeSheetDetailInsert(var ToTimeSheetDetail: Record "Time Sheet Detail"; FromTimeSheetDetail: Record "Time Sheet Detail"; var IsHandled: Boolean)
    // begin
    //     if ToTimeSheetDetail.Type = ToTimeSheetLine.Type::Job then begin
    //         ToTimeSheetDetail."New Job No." := FromTimeSheetDetail."Job No.";
    //         ToTimeSheetDetail."New Job Task No." := FromTimeSheetDetail."Job Task No.";
    //     end;
    // end;

    // [EventSubscriber(ObjectType::Report, Report::"Create Time Sheets", OnResourceOnAfterGerRecordOnAfterTimeSheetHeaderInserted, '', false, false)]
    // local procedure OnResourceOnAfterGerRecordOnAfterTimeSheetHeaderInserted(TimeSheetHeader: Record "Time Sheet Header"; Resource: Record Resource)
    // var
    //     //TimeSheet_Header: Record "Time Sheet Header";
    //     StartDate: Date;
    //     EndDate: Date;
    //     CreateTimeSheets: Report "Create Time Sheets";
    // begin
    //     if TimeSheetHeader.FindLast() then begin
    //         EndDate := TimeSheetHeader."Ending Date";

    //         // S'il reste une semaine à créer
    //         if EndDate + 7 <= CalcDate('<CM>', EndDate) then begin
    //             StartDate := EndDate + 1;

    //             RunCreateTimeSheetBatch(StartDate, 1);
    //         end;
    //     end;
    // End;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Time Sheet Approval Management", OnBeforePostAbsence, '', false, false)]
    local procedure OnBeforePostAbsence(var TimeSheetLine: Record "Time Sheet Line"; var IsHandled: Boolean)
    var
        Resource: Record Resource;
        TimeSheetHeader: Record "Time Sheet Header";
        TimeSheetDetail: Record "Time Sheet Detail";
        Employee: Record Employee;
        EmployeeAbsence: Record "Employee Absence";
        TimeSheetMgt: Codeunit "Time Sheet Management";
        TimeSheetPostingEntry: Record "Time Sheet Posting Entry";
    begin
        TimeSheetHeader.Get(TimeSheetLine."Time Sheet No.");
        Resource.Get(TimeSheetHeader."Resource No.");
        Employee.SetRange("Resource No.", TimeSheetHeader."Resource No.");
        Employee.FindFirst();
        TimeSheetDetail.SetRange("Time Sheet No.", TimeSheetLine."Time Sheet No.");
        TimeSheetDetail.SetRange("Time Sheet Line No.", TimeSheetLine."Line No.");
        if TimeSheetDetail.FindSet(true) then
            repeat
                EmployeeAbsence.SetRange("Employee No.", Employee."No.");
                EmployeeAbsence.SetRange("From Date", TimeSheetDetail.Date);
                IF EmployeeAbsence.FindFirst() THEN begin
                    EmployeeAbsence.Validate("Cause of Absence Code", TimeSheetDetail."Cause of Absence Code");
                    EmployeeAbsence.Validate(Quantity, TimeSheetDetail.Quantity);
                    EmployeeAbsence.Modify(true);

                    TimeSheetDetail.Posted := true;
                    TimeSheetDetail.Modify();

                    TimeSheetPostingEntry.SetRange("Time Sheet No.", TimeSheetDetail."Time Sheet No.");
                    TimeSheetPostingEntry.SetRange("Time Sheet Line No.", TimeSheetDetail."Time Sheet Line No.");
                    TimeSheetPostingEntry.SetRange("Time Sheet Date", TimeSheetDetail.Date);
                    if TimeSheetPostingEntry.FindFirst() then begin
                        TimeSheetPostingEntry.Quantity := TimeSheetDetail.Quantity;
                        TimeSheetPostingEntry."Document No." := '';
                        TimeSheetPostingEntry."Posting Date" := TimeSheetDetail.Date;
                        TimeSheetPostingEntry.Description := TimeSheetLine.Description;
                        TimeSheetPostingEntry.Modify();
                    end;
                end else begin

                    EmployeeAbsence.Init();
                    EmployeeAbsence.Validate("Employee No.", Employee."No.");
                    EmployeeAbsence.Validate("From Date", TimeSheetDetail.Date);
                    EmployeeAbsence.Validate("Cause of Absence Code", TimeSheetDetail."Cause of Absence Code");
                    EmployeeAbsence.Validate("Unit of Measure Code", Resource."Base Unit of Measure");
                    EmployeeAbsence.Validate(Quantity, TimeSheetDetail.Quantity);
                    EmployeeAbsence.Insert(true);

                    TimeSheetDetail.Posted := true;
                    TimeSheetDetail.Modify();
                    TimeSheetMgt.CreateTSPostingEntry(
                      TimeSheetDetail,
                      TimeSheetDetail.Quantity,
                      TimeSheetDetail.Date,
                      '',
                      TimeSheetLine.Description);
                end;
            // else
            //     repeat
            //         EmployeeAbsence.Validate("From Date", TimeSheetDetail.Date);
            //         EmployeeAbsence.Validate("Cause of Absence Code", TimeSheetDetail."Cause of Absence Code");
            //         EmployeeAbsence.Validate("Unit of Measure Code", Resource."Base Unit of Measure");
            //         EmployeeAbsence.Validate(Quantity, TimeSheetDetail.Quantity);
            //         EmployeeAbsence.Modify(true);

            //         TimeSheetDetail.Posted := true;
            //         TimeSheetDetail.Modify();

            //         TimeSheetPostingEntry.SetRange("Time Sheet No.", TimeSheetDetail."Time Sheet No.");
            //         TimeSheetPostingEntry.SetRange("Time Sheet Line No.", TimeSheetDetail."Time Sheet Line No.");
            //         TimeSheetPostingEntry.SetRange("Time Sheet Date", TimeSheetDetail.Date);
            //         if TimeSheetPostingEntry.FindFirst() then begin
            //             TimeSheetPostingEntry.Quantity := TimeSheetDetail.Quantity;
            //             TimeSheetPostingEntry."Document No." := '';
            //             TimeSheetPostingEntry."Posting Date" := TimeSheetDetail.Date;
            //             TimeSheetPostingEntry.Description := TimeSheetLine.Description;
            //             TimeSheetPostingEntry.Modify();
            // UNTIL EMPLOYEEABSENCE.NEXT() = 0;

            //             // TimeSheetMgt.CreateTSPostingEntry(
            //             //   TimeSheetDetail,
            //             //   TimeSheetDetail.Quantity,
            //             //   TimeSheetDetail.Date,
            //             //   '',
            //             //   TimeSheetLine.Description);
            //         end;
            until TimeSheetDetail.Next() = 0;

        TimeSheetLine.Posted := true;
        TimeSheetLine.Modify();
        IsHandled := true;
    end;


    [EventSubscriber(ObjectType::Table, Database::"Time Sheet Header", OnBeforeCheckTimeSheetLine, '', false, false)]
    local procedure OnBeforeCheckTimeSheetLine(TimeSheetLine: Record "Time Sheet Line"; var IsHandled: Boolean)
    begin
        TimeSheetLine.TestField(Status, TimeSheetLine.Status::Approved);
        if TimeSheetLine.Type = TimeSheetLine.Type::Absence then
            TimeSheetLine.TestField(Posted, true);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, OnBeforeExistUnprocessedTimeSheets, '', false, false)]
    local procedure OnBeforeExistUnprocessedTimeSheets(Resource: Record Resource; var Result: Boolean; var IsHandled: boolean);
    var
        TimeSheetHeader: Record "Time Sheet Header";
        TimeSheetLine: Record "Time Sheet Line";
    begin
        TimeSheetHeader.SetCurrentKey("Resource No.");
        TimeSheetHeader.SetRange("Resource No.", Resource."No.");
        if TimeSheetHeader.FindSet() then
            repeat
                TimeSheetLine.SetRange("Time Sheet No.", TimeSheetHeader."No.");
                TimeSheetLine.SetRange(Posted, false);
                if not TimeSheetLine.IsEmpty() then begin
                    if TimeSheetLine.Status = TimeSheetLine.Status::Approved then begin
                        TimeSheetLine.Posted := true;
                        TimeSheetLine.Modify();
                        Result := false;
                    end else
                        Result := true;
                end;
            until TimeSheetHeader.Next() = 0;
        Result := false;
        IsHandled := true;
    end;

    var
        Functions: Codeunit "ALMSub_Functions";
        DimMgt: Codeunit DimensionManagement;
        PaymentToleranceMgt: Codeunit "Payment Tolerance Management";

}