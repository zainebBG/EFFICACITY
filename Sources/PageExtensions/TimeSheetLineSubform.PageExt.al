pageextension 50107 "Time Sheet Lines Subform Ext" extends "Time Sheet Lines Subform"
{
    layout
    {
        addafter(Description)
        {
            field("Resource Type"; Rec."Resource Type")
            {
                ApplicationArea = all;
                Caption = 'Resource Type';
                Visible = true;
                Editable = false;
            }
            field("New Job No."; Rec."New Job No.")
            {
                ApplicationArea = all;
                Caption = 'Project No.';
                Visible = true;
                trigger OnLookup(var Text: Text): Boolean
                var
                    JobRec: Record Job;
                    CustomJobPage: Page LookupJobTimeSheetPage;
                begin
                    JobRec.Reset();

                    if JobRec.Get(Text) then
                        CustomJobPage.SetRecord(JobRec);
                    REC.CalcFields("Resource Type");
                    JobRec.SetRange("Project Type", Rec."Resource Type");
                    CustomJobPage.SetTableView(JobRec);
                    CustomJobPage.LookupMode(true);

                    if CustomJobPage.RunModal() = Action::LookupOK then begin
                        CustomJobPage.GetRecord(JobRec);
                        Text := JobRec."No.";
                        CurrPage.SaveRecord();
                        exit(true);
                    end;

                    exit(false);
                end;
            }
            field("New Job Task No."; Rec."New Job Task No.")
            {
                ApplicationArea = all;
                Caption = 'Project Task No.';
                Visible = true;
                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
            field(Posted1; Rec.Posted)
            {
                ApplicationArea = all;
                Caption = 'Posted';
                Visible = true;
                editable = true;
            }
        }
        modify("Job Task No.")
        {
            Visible = false;
        }
        modify("Job No.")
        {
            Visible = false;
        }
        modify(Field6)
        {
            Visible = false;
        }
        modify(Field7)
        {
            Visible = false;
        }
    }
}