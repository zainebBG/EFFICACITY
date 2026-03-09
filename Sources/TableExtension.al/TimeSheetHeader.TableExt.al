tableextension 50106 "TimeSheetHeaderExt" extends "Time Sheet Header"
{
    fields
    {
        field(50100; "Resource Type"; Enum "Project/Resource Type")
        {
            Caption = 'Resource Type';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(50101; "Project Manager"; Boolean)
        {
            Caption = 'Project Manager';

        }
    }
}