tableextension 50107 "TimeSheetLineExt" extends "Time Sheet Line"
{
    fields
    {
        field(50100; "Resource Type"; Enum "Project/Resource Type")
        {
            Caption = 'Resource Type';
            FieldClass = FlowField;
            CalcFormula = Lookup("Time Sheet Header"."Resource Type" where("No." = field("Time Sheet No.")));
            //TableRelation = "Time Sheet Header"."Resource Type" where("No." = field("Time Sheet No."));
        }
        field(50101; "New Job No."; Code[20])
        {
            Caption = 'Project No.';
            TableRelation = if ("Resource Type" = CONST(Administrative))
            Job WHERE(Status = FILTER(Open))
            ELSE IF ("Resource Type" = CONST("Not Administrative"))
            Job WHERE("Project Type" = CONST("Not Administrative"),
                      Status = FILTER(Open));

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                Rec.Validate("Job No.", "New Job No.");
                // if "New Job No." <> '' then begin
                //     Job.Get("New Job No.");
                //     Description := Job.Description;
                // end;
                // if "New Job No." <> '' then begin
                //     TestField(Type, Type::Job);
                //     Job.Get("New Job No.");
                //     if Job.Blocked = Job.Blocked::All then
                //         Job.TestBlocked();
                //     if Job.Status = Job.Status::Completed then
                //         Job.TestStatusCompleted();
                // end;
                Validate("New Job Task No.", '');

            end;
        }
        field(50102; "New Job Task No."; Code[20])
        {
            Caption = 'Project Task No.';
            TableRelation = "Job Task"."Job Task No." where("Job No." = field("New Job No."), "Job Task Type" = filter(Posting));

            trigger OnValidate()
            begin
                Validate("Job Task No.", "New Job Task No.");
                if "New Job Task No." <> '' then begin
                    TestField(Type, Type::Job);
                    JobTask.Get("New Job No.", "New Job Task No.");
                    JobTask.TestField("Job Task Type", JobTask."Job Task Type"::Posting);
                    if Job.Get("New Job No.") then
                        Description := Job.Description;
                end;
            end;
        }
        field(50103; "Project Manager"; Boolean)
        {
            Caption = 'Project Manager';
            FieldClass = FlowField;
            CalcFormula = Lookup("Time Sheet Header"."Project Manager" where("No." = field("Time Sheet No.")));
        }
        field(50104; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Time Sheet Header"."Resource No." WHERE("No." = FIELD("Time Sheet No.")));
            Editable = false;
            TableRelation = Resource."No.";
        }
        field(50105; "Resource Name"; Text[100])
        {
            Caption = 'Ressource Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name WHERE("No." = FIELD("Resource No.")));
            Editable = false;
        }
        field(50106; "ArchivedResource No."; Code[20])
        {
            Caption = 'Resource No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Time Sheet Header Archive"."Resource No." where("No." = FIELD("Time Sheet No.")));
            Editable = false;
            TableRelation = Resource."No.";
        }
        field(50107; "Archived Resource Name"; Text[100])
        {
            Caption = 'Ressource Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name WHERE("No." = FIELD("Resource No.")));
            Editable = false;
        }
        modify("Job No.")
        {
            trigger OnAfterValidate()
            begin
                if "Job No." <> "New Job No." then
                    "New Job No." := "Job No.";
            end;
        }
        modify("Job Task No.")
        {
            trigger OnAfterValidate()
            begin
                if "Job Task No." <> "New Job Task No." then
                    "New Job Task No." := "Job Task No.";
            end;
        }
        modify(Posted)
        {
            Caption = 'Posted';
            trigger OnAfterValidate()
            var
                TimeSheetLine: Record "Time Sheet Line";
                TimeSheetHeader: Record "Time Sheet Header";
            begin
                // On n'agit que si la ligne vient d'être dé-postée (Posted passé à FALSE)
                if not Rec.Posted then begin
                    TimeSheetLine.SetRange("Time Sheet No.", Rec."Time Sheet No.");
                    TimeSheetLine.SetRange(Type, TimeSheetLine.Type::Absence);
                    TimeSheetLine.SetRange(Posted, true);
                    if TimeSheetLine.IsEmpty() then begin
                        if TimeSheetHeader.Get(Rec."Time Sheet No.") then begin
                            TimeSheetHeader."posted Exists" := false;
                            TimeSheetHeader.Modify();
                        end;
                    end;
                end;
            end;
        }
    }

    var
        Job: Record Job;
        JobTask: Record "Job Task";
}
