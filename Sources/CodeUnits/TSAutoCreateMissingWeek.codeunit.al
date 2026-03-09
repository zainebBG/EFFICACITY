// codeunit 50104 "TS Auto Create Missing Week"
// {
//     Subtype = Normal;

//     trigger OnRun()
//     begin
//         CreateMissingWeekIfAny();
//     end;

//     local procedure CreateMissingWeekIfAny()
//     var
//         TimeSheetHeader: Record "Time Sheet Header";
//         CreateTimeSheets: Report "Create Time Sheets";
//         StartDate: Date;
//         EndDate: Date;
//     begin
//         // Dernière feuille de temps créée
//         if not TimeSheetHeader.FindLast() then
//             exit;

//         EndDate := TimeSheetHeader."Ending Date";

//         // Vérifie s'il reste une semaine complète à créer avant fin de mois
//         if EndDate + 7 <= CalcDate('<CM>', EndDate) then begin
//             StartDate := EndDate + 1;

//             // Passage des paramètres via la request page
//             Clear(CreateTimeSheets);
//             CreateTimeSheets.SetTableView(TimeSheetHeader);
//             CreateTimeSheets.fil;

//             CreateTimeSheets.RunModal();
//         end;
//     end;
// }