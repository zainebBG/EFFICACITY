table 50112 "Analysis Buffer"
{
    TableType = Temporary;
    Caption = 'Tampon d''analyse';

    fields
    {
        field(1; "Entry No."; Integer) { AutoIncrement = true; }

        // Champs de regroupement
        field(2; "Resource No."; Code[20]) { Caption = 'N° Ressource'; TableRelation = Resource; }
        field(3; "Resource Name"; Text[100]) { Caption = 'Nom Ressource'; }
        field(4; "Job No."; Code[20]) { Caption = 'N° Projet'; TableRelation = Job; }
        field(5; "Job Description"; Text[100]) { Caption = 'Description Projet'; }

        // Champs de période ajoutés
        field(6; "Starting Date"; Date) { Caption = 'Date de début'; }
        field(7; "Ending Date"; Date) { Caption = 'Date de fin'; }

        // Champs de calcul
        field(10; "Qty Realized"; Decimal) { Caption = 'Total Quantité Réalisée'; DecimalPlaces = 2 : 5; }
        field(11; "Cost Realized"; Decimal) { Caption = 'Coût total réalisé'; DecimalPlaces = 2 : 2; }
        field(12; "Qty Budget"; Decimal) { Caption = 'Quantité Prévisionnelle'; DecimalPlaces = 2 : 5; }
        field(13; "Cost Budget"; Decimal) { Caption = 'Coût Prévisionnel'; DecimalPlaces = 2 : 2; }
        field(14; "Variance"; Decimal) { Caption = 'Écart Coût'; DecimalPlaces = 2 : 2; }
        field(15; "Allocation %"; Decimal) { Caption = '% Répartition'; DecimalPlaces = 2 : 2; }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        // Index pour faciliter le regroupement par Projet et par Mois
        key(GroupKey; "Job No.", "Starting Date") { }
    }
}