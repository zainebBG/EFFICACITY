tableextension 50108 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(50100; "Final Invoiced Date"; Date)
        {
            Caption = 'Final Invoiced Date';
            DataClassification = CustomerContent;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                SalesHeader: Record "Sales Header";
            begin
                if Rec.Type <> Rec.Type::" " then begin
                    IF SalesHeader.get(Rec."Document Type", Rec."Document No.") then
                        IF Rec."Final Invoiced Date" = 0D THEN BEGIN
                            Rec.Validate("Final Invoiced Date", SalesHeader."Promised Delivery Date");
                        end;
                end;
            end;
        }
    }
}