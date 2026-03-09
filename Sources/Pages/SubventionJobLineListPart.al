page 50108 "Subvention Job Lines Sub"
{
    Caption = 'Consumed Budget Per Project';
    PageType = ListPart;
    SaveValues = true;
    SourceTable = "Subvention Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Job No."; Rec."Job No.")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }
                field("Job Shortcut Dimension 1 Code"; Rec."Job Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }
                field("Job Shortcut Dimension 2 Code"; Rec."Job Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }
                field("Job Shortcut Dimension 3 Code"; Rec."Job Shortcut Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Style = Strong;
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                }
                field("Expected Settlement Date"; Rec."Expected Settlement Date")
                {
                    ApplicationArea = All;
                }
                field("Actual Settlement Date"; Rec."Actual Settlement Date")
                {
                    ApplicationArea = All;
                }
                field("Amount"; Rec."Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

