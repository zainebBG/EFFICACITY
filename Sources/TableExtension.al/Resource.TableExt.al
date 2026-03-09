tableextension 50101 "Resource Extension" extends Resource
{
    fields
    {
        field(50100; "Resource Type"; Enum "Project/Resource Type")
        {
            Caption = 'Resource Type';
            DataClassification = CustomerContent;
            //  InitValue = "Not Administrative";
        }
        field(50101; "Project Manager"; Boolean)
        {
            Caption = 'Project Manager';
            DataClassification = CustomerContent;
        }
        field(50102; "MAD"; Boolean)
        {
            Caption = 'MAD';
            DataClassification = CustomerContent;
        }
        modify("Unit Cost")
        {
            trigger OnAfterValidate()
            var
                CostHist: Record "Resource Cost History";
                LastHist: Record "Resource Cost History";
                NextLine: Integer;
            begin
                if (Rec."Unit Cost" = xRec."Unit Cost") or (Rec."No." = '') then exit;

                LastHist.SetRange("Resource No.", Rec."No.");
                if LastHist.FindLast() then begin
                    NextLine := LastHist."Line No." + 10000;
                    if LastHist."Ending Date" = 0D then begin
                        LastHist."Ending Date" := CalcDate('<-1D>', WorkDate());
                        LastHist.Modify();
                    end;
                end else
                    NextLine := 10000;

                CostHist.Init();
                CostHist."Resource No." := Rec."No.";
                CostHist."Line No." := NextLine;
                CostHist."Starting Date" := WorkDate();
                CostHist."Unit Cost" := Rec."Unit Cost";
                CostHist.Insert();
            end;
        }
    }
}