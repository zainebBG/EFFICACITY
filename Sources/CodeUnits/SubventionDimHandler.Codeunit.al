codeunit 50102 "ALMSub_SubventionDimHandler"
{
    Subtype = Normal;
    Access = Internal;
    procedure GenerateDimSetFromShortcuts(var Subvention: Record ALMSub_Subvention)
    var
        GLSetup: Record "General Ledger Setup";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimMgmt: Codeunit "DimensionManagement";
    begin
        TempDimSetEntry.DeleteAll();
        GLSetup.Get();

        if Subvention."Shortcut Dimension 1 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry."Dimension Code" := GLSetup."Global Dimension 1 Code";
            TempDimSetEntry."Dimension Value Code" := Subvention."Shortcut Dimension 1 Code";
            TempDimSetEntry.Insert();
        end;

        if Subvention."Shortcut Dimension 2 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry."Dimension Code" := GLSetup."Global Dimension 2 Code";
            TempDimSetEntry."Dimension Value Code" := Subvention."Shortcut Dimension 2 Code";
            TempDimSetEntry.Insert();
        end;

        if Subvention."Shortcut Dimension 3 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry."Dimension Code" := GLSetup."Shortcut Dimension 3 Code";
            TempDimSetEntry."Dimension Value Code" := Subvention."Shortcut Dimension 3 Code";
            TempDimSetEntry.Insert();
        end;
        if Subvention."Shortcut Dimension 4 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry."Dimension Code" := GLSetup."Shortcut Dimension 4 Code";
            TempDimSetEntry."Dimension Value Code" := Subvention."Shortcut Dimension 4 Code";
            TempDimSetEntry.Insert();
        end;
        if Subvention."Shortcut Dimension 5 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry."Dimension Code" := GLSetup."Shortcut Dimension 5 Code";
            TempDimSetEntry."Dimension Value Code" := Subvention."Shortcut Dimension 5 Code";
            TempDimSetEntry.Insert();
        end;
        // Obtenir un nouveau Dimension Set ID
        Subvention."Dimension Set ID" := DimMgmt.GetDimensionSetID(TempDimSetEntry);
    end;

    local procedure GetGlobalDimCode(DimNo: Integer): Code[20]
    var
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.Get();
        case DimNo of
            1:
                exit(GLSetup."Global Dimension 1 Code");
            2:
                exit(GLSetup."Global Dimension 2 Code");
            3:
                exit(GLSetup."Global Dimension 2 Code");
            4:
                exit(GLSetup."Global Dimension 2 Code");
            5:
                exit(GLSetup."Global Dimension 2 Code");
            else
                Error('Invalid Global Dimension No. %1', DimNo);
        end;
    end;
}