page 50112 "Invoicing Monthes List"
{
    Caption = 'Invoicing Monthes';
    PageType = List;
    SourceTable = "Invoicing Monthes";
    UsageCategory = Lists;
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            repeater(GroupName)
            {
                ShowCaption = false;

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                }
                field("January"; Rec."January")
                {
                    ApplicationArea = All;
                }
                field("February"; Rec."February")
                {
                    ApplicationArea = All;
                }
                field("March"; Rec."March")
                {
                    ApplicationArea = All;
                }
                field("April"; Rec."April")
                {
                    ApplicationArea = All;
                }
                field("May"; Rec."May")
                {
                    ApplicationArea = All;
                }
                field("June"; Rec."June")
                {
                    ApplicationArea = All;
                }
                field("July"; Rec."July")
                {
                    ApplicationArea = All;
                }
                field("August"; Rec."August")
                {
                    ApplicationArea = All;
                }
                field("September"; Rec."September")
                {
                    ApplicationArea = All;
                }
                field("October"; Rec."October")
                {
                    ApplicationArea = All;
                }
                field("November"; Rec."November")
                {
                    ApplicationArea = All;
                }
                field("December"; Rec."December")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
