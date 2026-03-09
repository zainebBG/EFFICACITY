// page 50120 GrantPowerBIOverview
// {
//     PageType = UserControlHost;
//     Caption = 'Grant Power BI Overview';
//     ApplicationArea = All;

//     layout
//     {
//         area(content)
//         {
//             usercontrol(PowerBIViewer; PowerBIManagement)
//             {
//                 ApplicationArea = All;
//                 // Caption = 'Power BI Viewer';
//                 // ToolTip = 'Displays Power BI reports.';
//                 // Width = 100%;
//                 // Height = 100%;

//                 // {
//                 //     ApplicationArea = All;
//                 trigger OnAfterGetCurrPage()
//                 begin
//                     CurrPage.PowerBIViewer.SetReportId('https://app.powerbi.com/groups/me/reports/f581c3e6-e228-4d58-b1a3-d8d6b342b7ac/3626c597e32403455a07?experience=power-bi');
//                     CurrPage.PowerBIViewer.SetGroupId('https://app.powerbi.com/groups/me/reports/f581c3e6-e228-4d58-b1a3-d8d6b342b7ac');
//                 end;
//             }
//         }
//     }
// }
