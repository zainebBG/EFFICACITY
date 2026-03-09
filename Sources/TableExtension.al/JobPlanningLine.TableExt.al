tableextension 50102 "JobPlanningLineExt" extends "Job Planning Line"
{
    fields
    {
        field(50100; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Job Task"."Global Dimension 1 Code" where("Job No." = field("Job No."), "Job Task No." = field("Job Task No.")));
        }
        field(50101; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Job Task"."Global Dimension 2 Code" where("Job No." = field("Job No."), "Job Task No." = field("Job Task No.")));
        }
    }
}