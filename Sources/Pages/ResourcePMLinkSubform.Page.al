page 50110 "Resource PM Link Subform"
{
    PageType = ListPart;
    SourceTable = "Resource PM Link";
    Caption = 'Resource PM Link';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {

                field("PM User ID"; Rec."PM User ID")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("PM User Name"; Rec."PM User Name")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = all;
                    Caption = 'Resource No.';
                }
                field("Resource Name"; Rec."Resource Name")
                {
                    ApplicationArea = all;
                    Caption = 'Resource Name';
                }

                field("Resource Group No."; Rec."Resource Group No.")
                {
                    ApplicationArea = all;
                    Caption = 'Resource Group No.';
                }
                field("Project No."; Rec."Project No.")
                {
                    ApplicationArea = all;
                    Caption = 'Project No.';
                }
            }
        }
    }


    local procedure CheckUserAccess(): Boolean
    var
        UserSetup: Record "User Setup";
        Resource: Record Resource;
    begin
        if UserSetup.Get(UserId) and UserSetup."Time Sheet Admin." then
            exit(true);

        Resource.SetRange("Time Sheet Owner User ID", UserId);
        if Resource.FindFirst() then
            exit(Resource."Project Manager");
        exit(false);
    end;
}