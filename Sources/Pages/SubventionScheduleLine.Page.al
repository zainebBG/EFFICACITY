// page 50107 "Subvention Payment Schedule"
// {
//     PageType = ListPart;
//     SourceTable = "Subvention Schedule Line";
//     ApplicationArea = All;
//     Caption = 'Subvention Schedule';

//     layout
//     {
//         area(content)
//         {
//             group(MonthGroup)
//             {
//                 ShowCaption = false;

//                 repeater(Lines)
//                 {
//                     field("Period No."; Rec."Period No.")
//                     {
//                         ApplicationArea = all;
//                     }
//                     field(Year; GetYear())
//                     {
//                         Caption = 'Year';
//                         Editable = false;
//                     }
//                     field("Month Name"; GetMonthName())
//                     {
//                         Caption = 'Month Name';
//                         Editable = false;
//                     }
//                     field("Accepted Percentage"; Rec."Accepted Percentage")
//                     {
//                         ApplicationArea = all;
//                     }
//                     field("Received Amount"; Rec."Received Amount")
//                     {
//                         ApplicationArea = all;
//                     }
//                     field("Consumed Amount"; Rec."Consumed Amount")
//                     {
//                         ApplicationArea = all;
//                         ToolTip = 'Specifies the value of the Consumed Amount field.', Comment = '%';
//                     }
//                     field("Remaining Amount"; Rec."Remaining Amount")
//                     {
//                         ApplicationArea = all;
//                         ToolTip = 'Specifies the value of the Montant restant field.', Comment = '%';
//                     }
//                 }
//             }
//         }
//     }
//     local procedure GetMonthName(): Text[30]
//     begin
//         exit(Format(Rec."Start Date", 0, '<Month Text>'));
//     end;

//     local procedure GetYear(): Text[30]
//     begin
//         exit(Format(Rec."Start Date", 0, '<Year4>'));
//     end;
// }