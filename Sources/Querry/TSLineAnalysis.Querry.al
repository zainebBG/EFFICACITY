query 50101 "TSLineAnalysisQuery"
{
    QueryType = Normal;
    Caption = 'Agrégation Temps par Projet';

    elements
    {
        // On commence par la ligne (votre base)
        dataitem(TSLine; "Time Sheet Line")
        {
            DataItemTableFilter = Type = const(Job);
            column(Job_No; "Job No.") { }

            // On joint l'entête pour avoir la ressource et la date
            dataitem(TSHeader; "Time Sheet Header")
            {
                DataItemLink = "No." = TSLine."Time Sheet No.";
                column(Resource_No; "Resource No.") { }
                column(Starting_Date; "Starting Date") { }

                // On joint la ressource pour filtrer les MAD
                dataitem(Resource; Resource)
                {
                    DataItemLink = "No." = TSHeader."Resource No.";
                    DataItemTableFilter = MAD = const(false);

                    // On joint le détail pour pouvoir faire le SUM (Quantité physique)
                    dataitem(TSDetail; "Time Sheet Detail")
                    {
                        DataItemLink = "Time Sheet No." = TSLine."Time Sheet No.",
                                       "Time Sheet Line No." = TSLine."Line No.";

                        column(Sum_Quantity; Quantity)
                        {
                            Method = Sum;
                        }
                    }
                }
            }
        }
    }
}