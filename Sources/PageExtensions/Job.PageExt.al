pageextension 50104 "Job Card Ext" extends "Job Card"
{
    layout
    {
        addafter("No. of Archived Versions")
        {
            field("Project Type"; Rec."Project Type")
            {
                ApplicationArea = all;
                Caption = 'Project Type';
                Visible = true;
            }
        }

    }
}