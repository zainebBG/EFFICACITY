tableextension 50100 "General Ledger Setup" extends "General Ledger Setup"
{
    fields
    {
        field(50100; "Subventions No. Series"; Code[20])
        {
            TableRelation = "No. Series";
            Caption = 'Subventions No. Series';
            DataClassification = CustomerContent;
        }
        field(50101; "Posting Group Subvention 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 1';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(1),
                                                                  Blocked = const(false));
        }
        field(50102; "Posting Group Subvention 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 2';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(2),
                                                                  Blocked = const(false));
        }
        field(50103; "Posting Group Subvention 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 3';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(3),
                                                                  Blocked = const(false));
        }
        field(50104; "Posting Group Subvention 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 4';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(4),
                                                                  Blocked = const(false));
        }
        field(50105; "Posting Group Subvention 5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 5';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(5),
                                                                  Blocked = const(false));
        }
        field(50106; "Posting Group Subvention 6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 6';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(6),
                                                                  Blocked = const(false));
        }
        field(50107; "Posting Group Subvention 7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 7';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(7),
                                                                  Blocked = const(false));
        }
        field(50108; "Posting Group Subvention 8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Group Subvention 8';
            TableRelation = "Setup Posting Group Subvention"."Posting Group" where("Global Posting Group No." = const(8),
                                                                  Blocked = const(false));
        }

    }

    procedure CaptionClassTranslate(CaptionClass: Text[80]) Caption: Text[250]
    begin
        SetupPostingGroupsubvention.Get();
        case CaptionClass of
            'MyCustomCaption':
                Caption := 'Nom dynamique selon config';
        end;
    end;

    var
        SetupPostingGroupsubvention: Record "Setup Posting Group Subvention";
        TxtPostingGroup: Label 'Posting Group %1';
        Caption1: Text[80];
}