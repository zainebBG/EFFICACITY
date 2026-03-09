pageextension 50123 "Time Sheet Lines Ext" extends "Time Sheet Lines"
{
    // layout
    // {
    //     addafter("Header Resource No.")
    //     {
    //         field("Resource Name"; Rec."Resource Name")
    //         {
    //             ApplicationArea = all;
    //             Caption = 'Resource Name';
    //             Visible = true;
    //             Editable = false;
    //         }
    //     }
    // }

    // trigger OnAfterGetRecord()
    // begin
    //     Rec.CalcFields("Resource No.", "Resource Name");
    //     if TempTimeSheetHeader.Get(Rec."Time Sheet No.") then begin
    //         Res.init;
    //         if Res.get(TempTimeSheetHeader."Resource No.") then;
    //     end;
    // end;

    // trigger OnOpenPage()
    // begin
    //     Rec.CalcFields("Resource No.", "Resource Name");
    //     if TempTimeSheetHeader.Get(Rec."Time Sheet No.") then begin
    //         Res.init;
    //         if Res.get(TempTimeSheetHeader."Resource No.") then;
    //     end;
    // end;

    var
        Res: Record Resource;
}