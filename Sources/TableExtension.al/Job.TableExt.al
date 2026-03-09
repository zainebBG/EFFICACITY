tableextension 50105 JobExt extends Job
{
    fields
    {
        field(50100; "Project Type"; Enum "Project/Resource Type")
        {
            Caption = 'Project Type';
            DataClassification = CustomerContent;
        }
    }
    fieldgroups
    {
        //  modify(DropDown)
        //         {
        //             remove("Bill-to Customer No.");
        //         }

        // fieldgroup(DropDown2; "No.", Description, "Starting Date", Status) 
        // {
        // }
    }
}