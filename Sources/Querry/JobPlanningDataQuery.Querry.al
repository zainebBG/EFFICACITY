query 50100 "Job Planning Data Query"
{
    QueryType = Normal;

    elements
    {
        dataitem(JobPlanningLine; "Job Planning Line")
        {
            column(Job_No; "Job No.") { }
            column(No; "No.") { } // N° Ressource
            column(Planning_Date; "Planning Date") { }

            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
            column(Sum_Cost_LCY; "Total Cost (LCY)")
            {
                Method = Sum;
            }
        }
    }
}