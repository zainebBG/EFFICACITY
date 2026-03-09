codeunit 50106 "Project Analysis Management"
{
    procedure RunAnalysis(var Buffer: Record "Analysis Buffer" temporary; GroupByRes: Boolean)
    var
        TSQuery: Query "TSLineAnalysisQuery";
        BufferSearch: Record "Analysis Buffer" temporary; // Variable de recherche
        Res: Record Resource;
        Job: Record Job;
        MStart: Date;
        UCo: Decimal;
        EntryNo: Integer;
        Resource: Record Resource;
    begin
        Buffer.Reset();
        Buffer.DeleteAll();
        EntryNo := 0;

        if TSQuery.Open() then begin
            while TSQuery.Read() do begin
                if (TSQuery.Starting_Date <> 0D) and (TSQuery.Job_No <> '') then begin

                    MStart := CalcDate('<-CM>', TSQuery.Starting_Date);
                    UCo := GetHistoricalCost(TSQuery.Resource_No, TSQuery.Starting_Date);

                    Resource.Init();
                    if Resource.get(TSQuery.Resource_No) and not (Resource.MAD) then begin
                        // --- TECHNIQUE POUR EVITER L'ENREGISTREMENT UNIQUE ---
                        BufferSearch.Copy(Buffer, true); // Partage les données temporaires
                        BufferSearch.Reset();
                        if GroupByRes then
                            BufferSearch.SetRange("Resource No.", TSQuery.Resource_No);
                        BufferSearch.SetRange("Job No.", TSQuery.Job_No);
                        BufferSearch.SetRange("Starting Date", MStart);

                        if BufferSearch.FindFirst() then begin
                            // Si trouvé, on met à jour la ligne existante
                            BufferSearch."Qty Realized" += TSQuery.Sum_Quantity;
                            BufferSearch."Cost Realized" += (TSQuery.Sum_Quantity * UCo);
                            BufferSearch.Modify();
                        end else begin
                            // Sinon, on insère une nouvelle ligne
                            EntryNo += 1;
                            Buffer.Init();
                            Buffer."Entry No." := EntryNo;
                            if GroupByRes then begin
                                Buffer."Resource No." := TSQuery.Resource_No;
                                if Res.Get(TSQuery.Resource_No) then
                                    Buffer."Resource Name" := Res.Name;
                            end;
                            Buffer."Job No." := TSQuery.Job_No;
                            if Job.Get(TSQuery.Job_No) then
                                Buffer."Job Description" := Job.Description;
                            Buffer."Starting Date" := MStart;
                            Buffer."Ending Date" := CalcDate('<CM>', MStart);
                            Buffer."Qty Realized" := TSQuery.Sum_Quantity;
                            Buffer."Cost Realized" := (TSQuery.Sum_Quantity * UCo);
                            if not Buffer.Insert() then Buffer.Modify();
                        end;
                    end;
                end;
            end;
            TSQuery.Close();
        end;

        // On libère tous les filtres avant le calcul des budgets
        Buffer.Reset();
        FinalizeBudget(Buffer, GroupByRes);
    end;

    local procedure FinalizeBudget(var Buffer: Record "Analysis Buffer" temporary; GroupByRes: Boolean)
    var
        PL: Record "Job Planning Line";
        TotalMonth: Record "Analysis Buffer" temporary;
    begin
        if Buffer.FindSet() then
            repeat
                PL.Reset();
                PL.SetRange("Job No.", Buffer."Job No.");
                if GroupByRes then
                    PL.SetRange("No.", Buffer."Resource No.");
                PL.SetRange("Planning Date", Buffer."Starting Date", Buffer."Ending Date");
                PL.CalcSums(Quantity, "Total Cost (LCY)");

                Buffer."Qty Budget" := PL.Quantity;
                Buffer."Cost Budget" := PL."Total Cost (LCY)";
                Buffer.Variance := Buffer."Cost Budget" - Buffer."Cost Realized";

                // Calcul % Répartition
                TotalMonth.Copy(Buffer, true);
                TotalMonth.Reset();
                if GroupByRes then
                    TotalMonth.SetRange("Resource No.", Buffer."Resource No.");
                TotalMonth.SetRange("Starting Date", Buffer."Starting Date");
                TotalMonth.CalcSums("Qty Realized");
                if TotalMonth."Qty Realized" <> 0 then
                    Buffer."Allocation %" := (Buffer."Qty Realized" / TotalMonth."Qty Realized") * 100;

                Buffer.Modify();
            until Buffer.Next() = 0;

        Buffer.Reset(); // Toujours Reset à la fin pour que la page voit tout
    end;

    local procedure GetHistoricalCost(R: Code[20]; D: Date): Decimal
    var
        H: Record "Resource Cost History";
        Resource: Record Resource;

    begin
        if (R = '') or (D = 0D) then
            exit(0);
        H.SetRange("Resource No.", R);
        H.SetFilter("Starting Date", '<=%1', D);
        H.SetFilter("Ending Date", '>=%1|%2', D, 0D);
        if H.FindLast() then
            exit(H."Unit Cost")
        else begin
            // Si pas de coût historique trouvé, on prend le coût actuel de la ressource
            Resource.Init();
            if Resource.Get(R) then
                exit(Resource."Unit Cost");
        end;

        exit(0);
    end;
}