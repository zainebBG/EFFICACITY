codeunit 50103 "Batch Time Sheet Approve"
{
    Subtype = Normal;

    procedure RunBatchApproval()
    var
        SelectedHeaders: Record "Time Sheet Header";
        TimeSheetLine: Record "Time Sheet Line";
        ConfirmBatch: Boolean;
        SuccessCount: Integer;
        SkipCount: Integer;
        TimeSheetAction: Enum "Time Sheet Action";
        TimeSheetHeader: Record "Time Sheet Header";
        ActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject;
        Job: Record Job;
    begin
        SuccessCount := 0;
        SelectedHeaders.Reset();
        SelectedHeaders.SetRange("Submitted Exists", true);
        if SelectedHeaders.FindSet() then begin
            repeat
                TimeSheetLine.Reset();
                TimeSheetLine.SetRange("Time Sheet No.", SelectedHeaders."No.");
                TimeSheetLine.SetRange(Status, TimeSheetLine.Status::Submitted);
                if TimeSheetLine.FindSet() then begin
                    repeat
                        if (Job.Get(TimeSheetLine."Job No.") and (Job.Status <> Job.Status::Completed)) OR (TimeSheetLine.Type = TimeSheetLine.Type::Absence)
                        OR (TimeSheetLine.Type = TimeSheetLine.Type::"Assembly Order") OR (TimeSheetLine.Type = TimeSheetLine.Type::Resource)
                        OR (TimeSheetLine.Type = TimeSheetLine.Type::Service) then begin
                            TimeSheetApprovalMgt.ProcessAction(TimeSheetLine, RefActionType::Approve);
                            if TimeSheetLine.Status = TimeSheetLine.Status::Approved then begin
                                SuccessCount += 1;
                                TimeSheetLine.Posted := true;
                                TimeSheetLine.Modify();
                            end
                        end
                        else
                            SkipCount += 1;
                    until TimeSheetLine.Next() = 0
                end
                else begin
                    case ActionType of
                        RefActionType::Submit:
                            TimeSheetAction := TimeSheetAction::Submit;
                        RefActionType::ReopenSubmitted:
                            TimeSheetAction := TimeSheetAction::"Reopen Submitted";
                        RefActionType::Approve:
                            TimeSheetAction := TimeSheetAction::Approve;
                        RefActionType::ReopenApproved:
                            TimeSheetAction := TimeSheetAction::"Reopen Approved";
                        RefActionType::Reject:
                            TimeSheetAction := TimeSheetAction::Reject;
                    end;
                end;
            until SelectedHeaders.Next() = 0;
        end;
        if SuccessCount > 0 then
            Message(Msg, SuccessCount, SkipCount);
    end;


    var
        TimeSheetMgt: Codeunit "Time Sheet Management";
        RefActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject;
        TimeSheetApprovalMgt: Codeunit "Time Sheet Approval Management";
        Msg: Label '%1 Time Sheet Lines are approved and %2 are ignored.';
        EmploymentQst: Label 'Time Sheet: %1 for dates prior to the Employment Date: %2  for Resource user.Do you still want to submit open lines?', Comment = '%1=Time Sheet No; %2= Resource Employment Date';

}