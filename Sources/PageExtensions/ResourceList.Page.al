pageextension 50122 "ResourceListActionExt" extends "Resource List"
{
    actions
    {
        addlast(Navigation)
        {
            action(ViewCostHistory)
            {
                ApplicationArea = All;
                Caption = 'Historique des coûts';
                ToolTip = 'Consulter l''évolution des coûts unitaires de la ressource sélectionnée.';
                Image = History;
                RunObject = Page "Resource Cost History";
                RunPageLink = "Resource No." = field("No.");
                Promoted = true;
                PromotedCategory = Process;
            }
        }
    }
}