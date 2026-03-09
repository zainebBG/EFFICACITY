pageextension 50109 "Manager TimeSheet List Ext" extends "Manager Time Sheet List"
{
    layout
    {
        addafter("Resource No.")
        {
            field("Resource Name1"; Rec."Resource Name")
            {
                ApplicationArea = all;
                Visible = true;
            }
        }
    }
    actions
    {
        modify(MoveTimeSheetsToArchive)
        { Visible = false; }
        addafter(MoveTimeSheetsToArchive)
        {
            action(MoveTimeSheetsToArchive1)
            {
                ApplicationArea = Jobs;
                Caption = 'Move Time Sheets to Archive';
                Image = Archive;
                ToolTip = 'Archive time sheets.';
                Visible = TimeSheetAdminActionsVisibleExt;
                Enabled = TimeSheetAdminActionsVisibleExt and ApprovedExists;

                trigger OnAction()
                var
                    TimeSheetHeader: Record "Time Sheet Header";
                    MoveTimeSheetstoArchive: Report "Move Time Sheets to Archive";
                    SelectionFilterManagement: Codeunit SelectionFilterManagement;
                    RecordRef: RecordRef;
                    TimeSheetNoFilter: Text;
                begin
                    CurrPage.SetSelectionFilter(TimeSheetHeader);
                    RecordRef.GetTable(TimeSheetHeader);
                    TimeSheetNoFilter := SelectionFilterManagement.GetSelectionFilter(RecordRef, TimeSheetHeader.FieldNo("No."));
                    TimeSheetHeader.SetFilter("No.", TimeSheetNoFilter);
                    MoveTimeSheetstoArchive.SetTableView(TimeSheetHeader);
                    MoveTimeSheetstoArchive.Run();
                end;
            }
        }
        addafter("Edit Time Sheet")
        {
            action("Approve In Batch")
            {
                Caption = 'Approve In Batch';
                Image = Approve;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = ApprovedVisible;
                ToolTip = 'Validate all submitted timesheets.';

                trigger OnAction()
                begin
                    BatchTimeSheet.RunBatchApproval();
                End;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        ApprovedExists := Rec."Approved Exists";
    end;

    trigger OnOpenPage()
    var
    begin
        UserSetup.Get(UserId);
        if not UserSetup."Time Sheet Admin." then
            ApprovedVisible := false
        else
            ApprovedVisible := true;

        if UserSetup.Get(UserId) then
            CurrPage.Editable := UserSetup."Time Sheet Admin.";
        TimeSheetAdminActionsVisibleExt := UserSetup."Time Sheet Admin.";

    end;

    var
        TimeSheetAdminActionsVisibleExt: Boolean;
        ApprovedExists: Boolean;
        ApprovedVisible: Boolean;
        UserSetup: Record "User Setup";
        BatchTimeSheet: Codeunit "Batch Time Sheet Approve";
}