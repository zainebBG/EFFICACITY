// pageextension 50120 PurchInvoicePageExt extends "Purchase Invoice"
// {
//     // Add new fields or actions here

//     layout
//     {
//         // Example: Add a new field to the page
//         addlast(General)
//         {
//             field("Posting Description 1"; Rec."Posting Description")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'This is a new field added to the Purchase Order page.';
//                 Editable = true;
//             }
//         }
//     }
// }